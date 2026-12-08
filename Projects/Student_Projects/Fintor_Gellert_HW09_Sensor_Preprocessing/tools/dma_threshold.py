"""HW09: inspectable PYNQ 3.0.1 AXI DMA threshold driver and timing helpers.

The FPGA (`threshold_axis.v`) processes four packed uint8 pixels per 32-bit
AXI4-Stream beat at FCLK_CLK0 (100 MHz by default, 1-deep elastic output stage).
The helper performs no silent CPU fallback: missing FPGA hardware raises errors.
"""
from pathlib import Path
from time import monotonic, perf_counter_ns

import numpy as np


DEFAULT_PL_CLOCK_HZ = 100_000_000.0


def reference_threshold(image, threshold):
    """CPU reference: 255 if pixel >= threshold, otherwise zero."""
    img = np.asarray(image)
    if img.ndim != 2 or img.dtype != np.uint8:
        raise ValueError("Expected a two-dimensional uint8 grayscale image")
    threshold = int(threshold)
    if not (0 <= threshold <= 255):
        raise ValueError("Threshold must be between 0 and 255")
    return np.where(img >= threshold, 255, 0).astype(np.uint8)


def pure_fpga_compute_us(n_pixels, clock_hz=DEFAULT_PL_CLOCK_HZ,
                         pixels_per_beat=4, pipeline_cycles=1):
    """Deterministic FPGA pipeline compute time in microseconds (no bus/driver overhead).

    For `threshold_axis.v`, each 32-bit AXI-Stream beat processes 4 pixels in
    parallel with a 1-cycle output register stage when downstream is ready.
    """
    n_pixels = int(n_pixels)
    if n_pixels <= 0:
        raise ValueError("n_pixels must be positive")
    beats = (n_pixels + pixels_per_beat - 1) // pixels_per_beat
    cycles = beats + int(pipeline_cycles)
    return cycles * (1_000_000.0 / float(clock_hz))


def locate_overlay():
    """Find matched bitstream and HWH relative to the notebook working directory."""
    for directory in (Path("../overlays"), Path("overlays"), Path(".")):
        bit = directory / "hw09_accelerator.bit"
        hwh = directory / "hw09_accelerator.hwh"
        if bit.is_file() and hwh.is_file():
            return bit.resolve(), hwh.resolve()
    raise FileNotFoundError(
        "hw09_accelerator.bit and hw09_accelerator.hwh missing: generate them in Vivado and copy "
        "the matching pair into HW09_PojectWork/overlays/ (or next to the notebook)."
    )


class ThresholdDMA:
    """DMA threshold engine; a new instance loads the FPGA overlay."""

    def __init__(self):
        # Late imports keep pure_fpga_compute_us and reference_threshold usable on a regular PC.
        from pynq import MMIO, Overlay, allocate

        self._allocate = allocate
        bit, _ = locate_overlay()
        self.overlay = Overlay(str(bit))
        if "axi_dma_0" not in self.overlay.ip_dict:
            raise RuntimeError("HWH does not describe axi_dma_0")
        if "threshold_gpio" not in self.overlay.ip_dict:
            raise RuntimeError("HWH does not describe threshold_gpio")
        self.dma = self.overlay.axi_dma_0
        info = self.overlay.ip_dict["threshold_gpio"]
        self._gpio = MMIO(info["phys_addr"], info.get("addr_range", 0x1000))
        self._gpio.write(0x04, 0)  # all eight threshold bits are outputs
        self._gpio.write(0x00, 128)
        self.clock_hz = self._detect_pl_clock_hz()

    def _detect_pl_clock_hz(self):
        """Query FCLK0 frequency on PYNQ if available, falling back to 100 MHz."""
        try:
            from pynq.ps import Clocks

            mhz = float(Clocks.fclk0_mhz)
            if mhz > 0:
                return mhz * 1_000_000.0
        except Exception:
            pass
        return DEFAULT_PL_CLOCK_HZ

    def _validate_inputs(self, image, threshold):
        """Validate grayscale image geometry, threshold range, and DMA length limit."""
        gray = np.asarray(image)
        if gray.dtype != np.uint8 or gray.ndim != 2:
            raise ValueError("Expected an H x W image with dtype uint8")
        height, width = gray.shape
        if height == 0 or width == 0 or width % 4:
            raise ValueError("Image width must be a positive multiple of four pixels")
        th = int(threshold)
        if not (0 <= th <= 255):
            raise ValueError("Threshold must be an integer between 0 and 255")
        nbytes = height * width
        maximum = getattr(self.dma, "buffer_max_size", (1 << 23) - 1)
        if nbytes > maximum:
            raise ValueError(
                "Frame has {} bytes; DMA allows at most {} per transaction".format(nbytes, maximum)
            )
        return gray, height, width, th, nbytes

    def _run_dma_transfer(self, input_buffer, output_buffer):
        """Execute one AXI DMA MM2S/S2MM transfer with a 5 s deadlock guard."""
        # Start S2MM BEFORE MM2S: the receiver must be ready for TLAST.
        self.dma.recvchannel.transfer(output_buffer)
        self.dma.sendchannel.transfer(input_buffer)
        # PYNQ's .wait() can block indefinitely when a faulty RTL omits TLAST.
        deadline = monotonic() + 5.0
        while not (self.dma.sendchannel.idle and self.dma.recvchannel.idle):
            if self.dma.sendchannel.error or self.dma.recvchannel.error:
                raise RuntimeError(
                    "DMA reported an error; check the Vivado AXI stream wiring and TLAST"
                )
            if monotonic() >= deadline:
                mmio = self.dma.mmio
                tx = mmio.read(0x04)  # MM2S_DMASR
                rx = mmio.read(0x34)  # S2MM_DMASR
                raise TimeoutError(
                    "DMA timeout: MM2S status 0x{:08X}, S2MM status 0x{:08X}. "
                    "Check TLAST, AXI clocks and HP0 mapping; reload the overlay "
                    "before retrying.".format(tx, rx)
                )
        self.dma.sendchannel.wait()
        self.dma.recvchannel.wait()

    def process(self, image, threshold=128):
        """Return (mask, times) without any software fallback.

        times contains prep_us, dma_us, total_us, and pure_fpga_us.
        total_us includes buffer allocation, input/output copy, and AXI DMA wait.
        """
        gray, height, width, th, nbytes = self._validate_inputs(image, threshold)

        start_ns = perf_counter_ns()
        source = np.ascontiguousarray(gray).reshape(-1)
        # No DRE is needed: pynq.allocate returns aligned 32-bit buffers,
        # and the frame contains a whole number of 32-bit words.
        input_buffer = self._allocate(shape=(nbytes // 4,), dtype=np.uint32)
        output_buffer = self._allocate(shape=(nbytes // 4,), dtype=np.uint32)
        try:
            input_buffer.view(np.uint8)[:] = source
            output_buffer[:] = 0
            self._gpio.write(0x00, th)
            prep_end = perf_counter_ns()
            self._run_dma_transfer(input_buffer, output_buffer)
            dma_end = perf_counter_ns()
            mask = output_buffer.view(np.uint8).reshape(height, width).copy()
            end_ns = perf_counter_ns()
        finally:
            input_buffer.close()
            output_buffer.close()
        times = {
            "prep_us": (prep_end - start_ns) / 1000.0,
            "dma_us": (dma_end - prep_end) / 1000.0,
            "total_us": (end_ns - start_ns) / 1000.0,
            "pure_fpga_us": pure_fpga_compute_us(nbytes, self.clock_hz),
        }
        return mask, times

    def benchmark_zero_copy(self, image, threshold=128, iterations=100, warmup=5):
        """Benchmark pre-allocated DMA streaming (excludes CMA alloc and host memcpy).

        Returns (mask, stats) with pure FPGA core timing and measured zero-copy DMA timing.
        """
        gray, height, width, th, nbytes = self._validate_inputs(image, threshold)
        iterations = max(1, int(iterations))
        warmup = max(0, int(warmup))
        source = np.ascontiguousarray(gray).reshape(-1)

        input_buffer = self._allocate(shape=(nbytes // 4,), dtype=np.uint32)
        output_buffer = self._allocate(shape=(nbytes // 4,), dtype=np.uint32)
        try:
            input_buffer.view(np.uint8)[:] = source
            output_buffer[:] = 0
            self._gpio.write(0x00, th)

            for _ in range(warmup):
                self._run_dma_transfer(input_buffer, output_buffer)

            t0 = perf_counter_ns()
            for _ in range(iterations):
                self._run_dma_transfer(input_buffer, output_buffer)
            t1 = perf_counter_ns()

            mask = output_buffer.view(np.uint8).reshape(height, width).copy()
        finally:
            input_buffer.close()
            output_buffer.close()

        dma_zero_copy_us = (t1 - t0) / (1000.0 * iterations)
        pure_fpga_us = pure_fpga_compute_us(nbytes, self.clock_hz)
        stats = {
            "iterations": iterations,
            "n_pixels": nbytes,
            "clock_hz": self.clock_hz,
            "pure_fpga_us": pure_fpga_us,
            "pure_fpga_fps": 1_000_000.0 / pure_fpga_us,
            "dma_zero_copy_us": dma_zero_copy_us,
            "dma_zero_copy_fps": 1_000_000.0 / dma_zero_copy_us if dma_zero_copy_us > 0 else 0.0,
            "bus_driver_overhead_us": max(0.0, dma_zero_copy_us - pure_fpga_us),
        }
        return mask, stats

    def benchmark_end_to_end(self, image, threshold=128, iterations=20, warmup=2):
        """Benchmark full host-to-FPGA-to-host round-trip including buffer allocation."""
        iterations = max(1, int(iterations))
        for _ in range(max(0, int(warmup))):
            self.process(image, threshold)

        prep_sum = 0.0
        dma_sum = 0.0
        total_sum = 0.0
        mask = None
        for _ in range(iterations):
            mask, t = self.process(image, threshold)
            prep_sum += t["prep_us"]
            dma_sum += t["dma_us"]
            total_sum += t["total_us"]

        total_us = total_sum / iterations
        dma_us = dma_sum / iterations
        prep_us = prep_sum / iterations
        return mask, {
            "iterations": iterations,
            "prep_us": prep_us,
            "dma_us": dma_us,
            "total_us": total_us,
            "copy_back_us": max(0.0, total_us - prep_us - dma_us),
            "end_to_end_fps": 1_000_000.0 / total_us if total_us > 0 else 0.0,
            "pure_fpga_us": pure_fpga_compute_us(np.asarray(image).size, self.clock_hz),
        }
