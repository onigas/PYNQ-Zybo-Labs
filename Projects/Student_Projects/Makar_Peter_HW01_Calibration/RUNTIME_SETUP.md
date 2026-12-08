# Runtime setup — Zybo Legacy

Archive-maintainer additions dated 2026-12-08. Original student files and provenance are unchanged.

`overlays/lab06.bit` and `overlays/lab06.hwh` are byte-identical copies from the course `Lab06/overlays/`. The calibration script already searches this directory relative to its own location.

Copy this complete project directory to the course-compatible Zybo Legacy/PYNQ board, open a terminal in it, and run:

```sh
python3 hw01_calibration.py
```

The script also supports an explicit `--bit` path. Its Python environment must support `time.perf_counter_ns()`. To generate the plot from the CSV, run `python3 plot_hw01.py` from the project directory with Matplotlib installed.

For rebuilding the accelerator, see [Lab06 hardware sources and scripts](../../../Lab06/hardware/). See the [runtime resource manifest](../RUNTIME_RESOURCES_MANIFEST.json) for the copied files' source commit and hashes. Static path and integrity checks passed; execution on a board remains unverified.
