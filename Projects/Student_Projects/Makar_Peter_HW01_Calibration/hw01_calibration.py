#!/usr/bin/env python3
# HW-01 — FPGA-Based Sensor Calibration and Arithmetic Processing
#
# Zybo Legacy / PYNQ
# Uses the existing Lab06 single-operation MAC overlay:
#   Y = A * B + C
# A: unsigned 8-bit, B: unsigned 8-bit, C: unsigned 16-bit, Y: unsigned 32-bit.
#
# Run on the Zybo:
#   python3 hw01_calibration.py
#
# Place lab06.bit and lab06.hwh together in one of:
#   ./overlays/, ../overlays/, or the same directory as this script.

import argparse
import csv
import math
import random
import statistics
import sys
import time
from pathlib import Path


SAMPLE_COUNT = 256
RANDOM_SEED = 2026
BENCHMARK_REPEATS = 5
DATA1, TRI1, DATA2, TRI2 = 0x00, 0x04, 0x08, 0x0C


def find_overlay_pair(script_dir: Path, explicit_bit: str = None):
    """Find a matching lab06.bit/lab06.hwh pair."""
    if explicit_bit:
        bit_path = Path(explicit_bit).expanduser().resolve()
        hwh_path = bit_path.with_suffix(".hwh")
        if not bit_path.is_file() or not hwh_path.is_file():
            raise FileNotFoundError(
                "A megadott bitstreamhez nem található a párja: "
                f"{bit_path} és {hwh_path}"
            )
        return bit_path, hwh_path

    folders = (
        script_dir / "overlays",
        script_dir.parent / "overlays",
        script_dir,
        Path.cwd() / "overlays",
        Path.cwd(),
    )
    checked = []
    for folder in folders:
        folder = folder.resolve()
        if folder in checked:
            continue
        checked.append(folder)
        bit_path = folder / "lab06.bit"
        hwh_path = folder / "lab06.hwh"
        if bit_path.is_file() and hwh_path.is_file():
            return bit_path, hwh_path

    searched = "\n".join(f"  - {p}" for p in checked)
    raise FileNotFoundError(
        "Nem találom a lab06.bit és lab06.hwh fájlokat azonos mappában.\n"
        "Tedd őket az ./overlays/ mappába, vagy add meg a --bit kapcsolót.\n"
        f"Ezeket a mappákat ellenőriztem:\n{searched}"
    )


def generate_samples(count=SAMPLE_COUNT):
    """Generate a deterministic, slowly varying unsigned 8-bit sensor signal."""
    rng = random.Random(RANDOM_SEED)
    values = []
    for i in range(count):
        base = 128.0 + 78.0 * math.sin(2.0 * math.pi * i / 128.0)
        noise = rng.randint(-5, 5)
        value = int(round(base + noise))
        values.append(max(0, min(255, value)))
    return values


def sw_mac(a, b, c):
    return int(a) * int(b) + int(c)


class FPGAMAC:
    """Small wrapper around the Lab06 AXI GPIO-based single MAC accelerator."""

    def __init__(self, bit_path: Path):
        try:
            from pynq import Overlay, MMIO
        except ImportError as exc:
            raise RuntimeError(
                "A PYNQ Python csomag nem importálható. Ezt a programot "
                "a Zybo PYNQ Linux rendszerén futtasd."
            ) from exc

        print(f"[INFO] Overlay betöltése: {bit_path}")
        self.overlay = Overlay(str(bit_path))
        self.MMIO = MMIO

        def find_gpio(fragment):
            matches = [
                (name, info)
                for name, info in self.overlay.ip_dict.items()
                if fragment in name.lower()
                and "axi_gpio" in info.get("type", "").lower()
            ]
            if len(matches) != 1:
                found = [name for name, _ in matches]
                raise RuntimeError(
                    f"A(z) '{fragment}' GPIO-ból pontosan egyet vártam, "
                    f"ehelyett {len(matches)} találat: {found}. "
                    "Ellenőrizd, hogy a Zybo Legacy lab06.bit/lab06.hwh "
                    "overlay-párt használod-e."
                )
            info = matches[0][1]
            return MMIO(info["phys_addr"], info.get("addr_range", 0x1000))

        self.ab_gpio = find_gpio("operands_gpio")
        self.c_gpio = find_gpio("c_gpio")
        self.y_gpio = find_gpio("result_gpio")

        # A and B: output; C: output; Y: input.
        self.ab_gpio.write(TRI1, 0x00000000)
        self.ab_gpio.write(TRI2, 0x00000000)
        self.c_gpio.write(TRI1, 0x00000000)
        self.y_gpio.write(TRI1, 0xFFFFFFFF)

        print("[OK] AXI GPIO blokkok megtalálva és konfigurálva.")
        for name, info in sorted(self.overlay.ip_dict.items()):
            if "gpio" in name.lower():
                print(f"     {name}: 0x{info['phys_addr']:08X}")

    @staticmethod
    def _validate(a, b, c):
        if not (isinstance(a, int) and 0 <= a <= 255):
            raise ValueError("A értéke 0..255 közötti egész legyen.")
        if not (isinstance(b, int) and 0 <= b <= 255):
            raise ValueError("B értéke 0..255 közötti egész legyen.")
        if not (isinstance(c, int) and 0 <= c <= 65535):
            raise ValueError("C értéke 0..65535 közötti egész legyen.")

    def calculate(self, a, b, c):
        self._validate(a, b, c)
        self.ab_gpio.write(DATA1, int(a))
        self.ab_gpio.write(DATA2, int(b))
        self.c_gpio.write(DATA1, int(c))
        return int(self.y_gpio.read(DATA1))

    def process(self, samples, a, c):
        return [self.calculate(a, int(b), c) for b in samples]


def python_loop(samples, a, c):
    return [int(a) * int(b) + int(c) for b in samples]


def numpy_vectorized(samples, a, c):
    import numpy as np
    b_array = np.asarray(samples, dtype=np.uint32)
    result = b_array * np.uint32(a) + np.uint32(c)
    return result.astype(np.uint32).tolist()


def verify_fpga(fpga, samples):
    """Run three calibration configurations and explicit boundary cases."""
    test_settings = [
        (0, 123, "zero gain"),
        (17, 1000, "ordinary calibration"),
        (255, 65535, "maximum gain and offset"),
    ]

    print("\n" + "=" * 68)
    print("HELYESSÉGI TESZTEK — FPGA kontra Python")
    print("=" * 68)

    total = 0
    mismatches = []
    for a, c, label in test_settings:
        expected = python_loop(samples, a, c)
        observed = fpga.process(samples, a, c)
        errors = [
            (i, samples[i], observed[i], expected[i])
            for i in range(len(samples))
            if observed[i] != expected[i]
        ]
        total += len(samples)
        print(
            f"{label:28s} A={a:3d}, C={c:5d}: "
            f"{len(errors)}/{len(samples)} eltérés"
        )
        mismatches.extend((label,) + item for item in errors[:5])

    # Explicit arithmetic boundaries, including the maximum possible output.
    boundary_tests = [
        (0, 0, 0),
        (0, 255, 65535),
        (255, 0, 0),
        (255, 255, 65535),
        (1, 255, 0),
        (255, 1, 65535),
    ]
    boundary_errors = []
    for a, b, c in boundary_tests:
        actual = fpga.calculate(a, b, c)
        expected = sw_mac(a, b, c)
        if actual != expected:
            boundary_errors.append((a, b, c, actual, expected))

    print(f"Határesetek: {len(boundary_tests) - len(boundary_errors)}"
          f"/{len(boundary_tests)} sikeres")
    print(f"Összes tesztelt adatminta: {total}")
    if boundary_errors:
        print("[HIBA] Határeset eltérések:", boundary_errors)
    if mismatches:
        print("[HIBA] Első eltérések (beállítás, index, B, FPGA, Python):")
        for item in mismatches[:10]:
            print("       ", item)

    if mismatches or boundary_errors:
        raise RuntimeError(
            "Az FPGA eredménye eltér a Python referenciától. "
            "A méréseket nem folytatom."
        )
    print("[OK] Minden FPGA számítás egyezik a Python referenciával.")


def benchmark(fpga, samples, a, c, repeats=BENCHMARK_REPEATS):
    """Compare end-to-end FPGA calls, a Python loop and NumPy."""
    print("\n" + "=" * 68)
    print("TELJESÍTMÉNYMÉRÉS")
    print("=" * 68)
    print(
        f"Minta: {len(samples)} | ismétlések: {repeats} | "
        f"A={a}, C={c}"
    )

    # Warm-up calls are deliberately outside the timed section.
    for b in samples[:10]:
        fpga.calculate(a, int(b), c)

    fpga_times = []
    python_times = []
    numpy_times = []

    for _ in range(repeats):
        t0 = time.perf_counter_ns()
        fpga_values = fpga.process(samples, a, c)
        t1 = time.perf_counter_ns()

        python_values = python_loop(samples, a, c)
        t2 = time.perf_counter_ns()

        numpy_values = numpy_vectorized(samples, a, c)
        t3 = time.perf_counter_ns()

        if fpga_values != python_values or numpy_values != python_values:
            raise RuntimeError("A benchmark során numerikus eltérés történt.")

        fpga_times.append((t1 - t0) / 1e6)
        python_times.append((t2 - t1) / 1e6)
        numpy_times.append((t3 - t2) / 1e6)

    results = [
        ("FPGA MAC (AXI + Python)", statistics.median(fpga_times)),
        ("Python ciklus", statistics.median(python_times)),
        ("NumPy vektorizált", statistics.median(numpy_times)),
    ]

    print("\nMedián futási idők a teljes 256 mintára:")
    print(f"{'Megoldás':30s} {'Idő (ms)':>12s} {'Idő (µs/minta)':>18s}")
    print("-" * 64)
    for name, ms in results:
        print(f"{name:30s} {ms:12.4f} {ms * 1000 / len(samples):18.2f}")

    print(
        "\nÉrtelmezés: az FPGA-idő tartalmazza a Python hívásokat, "
        "a három AXI GPIO írást és az eredmény AXI GPIO olvasását "
        "minden egyes mintánál. Ez nem a MAC RTL önálló számítási ideje."
    )
    return results


def save_outputs(samples, fpga_values, python_values, a, c, output_dir):
    output_dir.mkdir(parents=True, exist_ok=True)
    csv_path = output_dir / "hw01_calibration_results.csv"
    with csv_path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.writer(f)
        writer.writerow(["sample_index", "raw_B", "fpga_Y", "python_Y", "A", "C"])
        for i, (b, fy, py) in enumerate(zip(samples, fpga_values, python_values)):
            writer.writerow([i, b, fy, py, a, c])
    print(f"[OK] CSV mentve: {csv_path}")

    try:
        import matplotlib
        matplotlib.use("Agg")
        import matplotlib.pyplot as plt

        x = list(range(len(samples)))
        fig, ax_raw = plt.subplots(figsize=(11, 5))
        ax_cal = ax_raw.twinx()

        raw_line = ax_raw.plot(
            x, samples, label="Nyers szenzorminta B", linewidth=1.5
        )
        fpga_line = ax_cal.plot(
            x, fpga_values, label="FPGA kalibrált Y", linewidth=1.5
        )
        python_line = ax_cal.plot(
            x, python_values, "--", label="Python referencia Y", linewidth=1.2
        )

        ax_raw.set_xlabel("Mint index")
        ax_raw.set_ylabel("Nyers érték B (0–255)")
        ax_cal.set_ylabel("Kalibrált érték Y = A × B + C")
        ax_raw.set_title(
            f"HW-01 szenzorkalibráció — A={a}, C={c}\n"
            "A nyers és kalibrált értékek külön numerikus tartományban vannak."
        )
        lines = raw_line + fpga_line + python_line
        ax_raw.legend(lines, [line.get_label() for line in lines], loc="best")
        ax_raw.grid(True, alpha=0.25)
        fig.tight_layout()

        plot_path = output_dir / "hw01_calibration_plot.png"
        fig.savefig(plot_path, dpi=150)
        plt.close(fig)
        print(f"[OK] Grafikon mentve: {plot_path}")
    except ImportError:
        print(
            "[FIGYELEM] Matplotlib nem található, ezért grafikon nem készült. "
            "A CSV ettől még elkészült."
        )


def read_integer(prompt, minimum, maximum):
    while True:
        raw = input(prompt).strip()
        try:
            value = int(raw, 10)
        except ValueError:
            print("Egész számot adj meg.")
            continue
        if minimum <= value <= maximum:
            return value
        print(f"Az értéknek {minimum} és {maximum} között kell lennie.")


def main():
    parser = argparse.ArgumentParser(
        description="HW-01 FPGA szenzorkalibráció a Zybo Legacy Lab06 MAC overlay-jel."
    )
    parser.add_argument(
        "--bit",
        help="A lab06.bit teljes elérési útja; a .hwh fájlt ugyanott keresi.",
    )
    parser.add_argument(
        "--output-dir",
        default="hw01_output",
        help="CSV és grafikon mentési mappája (alapértelmezés: hw01_output).",
    )
    args = parser.parse_args()

    print("=" * 68)
    print("HW-01 — FPGA-BASED SENSOR CALIBRATION")
    print("Y = A * B + C | Zybo Legacy | Lab06 single MAC")
    print("=" * 68)

    script_dir = Path(__file__).resolve().parent
    bit_path, hwh_path = find_overlay_pair(script_dir, args.bit)
    print(f"[INFO] BIT: {bit_path}")
    print(f"[INFO] HWH: {hwh_path}")

    samples = generate_samples()
    print(f"[OK] {len(samples)} tesztminta generálva, tartomány: "
          f"{min(samples)}..{max(samples)}")

    fpga = FPGAMAC(bit_path)

    # Verify the hardware first. Stop if the real FPGA disagrees.
    verify_fpga(fpga, samples)

    print("\nKalibrációs paraméterek megadása.")
    print("A: gain / erősítés, 0..255")
    print("C: offset, 0..65535")
    print("Kilépéshez az A értékénél írd be: q")

    while True:
        raw_a = input("\nA (0..255, q = kilépés): ").strip().lower()
        if raw_a == "q":
            break
        try:
            a = int(raw_a, 10)
        except ValueError:
            print("Egész számot adj meg, vagy q a kilépéshez.")
            continue
        if not 0 <= a <= 255:
            print("A értéke 0..255 közötti egész legyen.")
            continue

        c = read_integer("C (0..65535): ", 0, 65535)

        print(f"\n[RUN] FPGA kalibráció: Y = {a} * B + {c}")
        fpga_values = fpga.process(samples, a, c)
        python_values = python_loop(samples, a, c)
        numpy_values = numpy_vectorized(samples, a, c)

        mismatches = sum(
            1 for x, y, z in zip(fpga_values, python_values, numpy_values)
            if x != y or y != z
        )
        print(f"[OK] FPGA / Python / NumPy eltérések: {mismatches}")
        print(f"     Y minimum: {min(fpga_values)}")
        print(f"     Y maximum: {max(fpga_values)}")
        print(f"     Első 10 eredmény: {fpga_values[:10]}")

        if mismatches:
            print("[HIBA] Az eredmények nem egyeznek; mentés és benchmark kihagyva.")
            continue

        benchmark(fpga, samples, a, c)
        save_outputs(
            samples, fpga_values, python_values, a, c, Path(args.output_dir)
        )
        print("\nA kalibráció módosítható. Az overlay nem töltődik újra.")

    print("\nProgram befejezve.")


if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        print("\nMegszakítva a felhasználó által.")
        sys.exit(130)
    except Exception as exc:
        print(f"\n[HIBA] {exc}", file=sys.stderr)
        sys.exit(1)
