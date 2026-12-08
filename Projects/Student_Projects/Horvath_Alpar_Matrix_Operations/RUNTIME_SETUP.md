# Runtime setup — Zybo Legacy

Archive-maintainer additions dated 2026-12-08. The original notebook, HTML export, README and provenance are unchanged.

The `overlays/` directory now contains byte-identical copies of `lab06.bit`, `lab06.hwh`, `lab06_batch.bit`, and `lab06_batch.hwh` from the course `Lab06/overlays/`. The notebook's existing `find_overlay_pair()` finds this directory when launched from the project directory.

1. Copy the complete student project directory to the Zybo Legacy board.
2. Open the HW-11 notebook from that directory in Jupyter.
3. The introductory sections also require the board's compatible PYNQ `base.bit` overlay (including `leds_gpio`). This standard board-image dependency is not replaced by the Lab06 accelerators. Use the course-compatible Zybo Legacy image.
4. Run the notebook in order. It loads the single-MAC overlay, then the batch overlay, then reloads the single-MAC overlay for matrix/vector operations.

The notebook uses `time.perf_counter_ns()` and `numpy.random.default_rng()`; the installed Python/NumPy environment must support those APIs. No environment upgrade was performed here.

For rebuilding the accelerators, see [Lab06 hardware sources and scripts](../../../Lab06/hardware/). This change supplies runtime binaries, not a separate copy of the hardware source tree.

See the [runtime resource manifest](../RUNTIME_RESOURCES_MANIFEST.json) for exact source commit, paths, and hashes. Static path and integrity checks passed; execution on a board remains unverified.
