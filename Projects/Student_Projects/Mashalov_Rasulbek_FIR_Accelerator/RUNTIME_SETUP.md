# Runtime setup — PYNQ-Z2

Archive-maintainer correction dated 2026-12-08. The original notebook and hardware files are unchanged.

The submitted notebook loads `fir_accel2.bit` and parses `fir_accel2.hwh` from its working directory. The original submission placed these files in the sibling `fir_accel_adaptation/` directory. Byte-identical copies have now been added alongside the notebook in `fir_accell_adapt_2/`; the original pair remains at its original path.

1. Copy the project to the PYNQ-Z2 board.
2. Open `fir_accell_adapt_2/FIR_accel_adaptation_2.ipynb` in Jupyter with the working directory set to `fir_accell_adapt_2/`.
3. Restart the kernel and run the notebook in order. The notebook creates its own `results/` directory for generated outputs.

Keep both `fir_accel2.bit` and `fir_accel2.hwh` next to the notebook. Use the PYNQ environment and dependencies described in the notebook; no environment compatibility test was performed here.

See the [runtime resource manifest](../RUNTIME_RESOURCES_MANIFEST.json) for source paths and hashes. The correction removes the observed relative-path mismatch; hardware execution and benchmark results remain unverified.
