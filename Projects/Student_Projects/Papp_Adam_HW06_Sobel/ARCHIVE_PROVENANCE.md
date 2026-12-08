# Archive provenance

- **Student:** Papp Adam
- **Project:** HW-06 — Sobel Edge Detection & Image Compositing
- **Submission:** PAPP_ADAM_J2TYOO_HW06.zip, supplied by the course instructor
- **Archived:** 2026-12-08
- **Scope:** all 15 original ZIP entries, extracted without changing their bytes or filenames; the ZIP is not duplicated here
- **Integrity:** source ZIP SHA-256 `8cddc081fdd74923c26a0c6ee4a5312301e3a8cdcce99a9696eb1b663d261b30`; per-file SHA-256 and Git blob hashes are recorded in [ARCHIVE_MANIFEST.json](ARCHIVE_MANIFEST.json)
- **Primary notebook:** [HW06_Sobel.ipynb](HW06_Sobel.ipynb)
- **Target board:** PYNQ-Z2; the supplied bitstream is not directly usable on Zybo Legacy

## Attribution and permissions

The main notebook attributes the precompiled overlay, hardware handoff, HLS reference source, and baseline HDMI flow to [Adhiraj4's reference project](https://github.com/Adhiraj4/Sobel-Edge-detection-and-inference-based-Image-Compositing-using-Vitis-HLS-for-Pynq-Z2-FPGA). It distinguishes those reused components from the student's Python/notebook extensions (HDMI modes, USB camera, interactive controls, and benchmarking). Preserve this attribution. Attribution is based on the submission; no independent byte comparison with the upstream project was performed for this import.

No explicit license or author redistribution permission was included in the ZIP. No license is inferred or added by this archive. The instructor requested publication; that request does not establish licensing rights over third-party material, including the reference design and images.

## Usage and documentation notes

Keep the original files together: the notebooks use relative paths. The actual overlay filenames are `base_hw06.bit` and `base_hw06.hwh`; the C++ source includes `composting_data.hpp`. The original README mentions older names (`base.bit`, `base.hwh`, and `compositing.hpp`) and a Python conversion script; the included conversion tool is `Convert_image_2_pixel.ipynb`. Original documentation is preserved unchanged.

The archive contains HLS source and a precompiled overlay, but no full Vivado project or build Tcl script. It should not be described as a complete hardware rebuild package.

## Verification and limitations

The ZIP passed CRC checks. All 15 extracted files match their ZIP entries by SHA-256. The three notebooks parse as JSON and their Python code cells pass static syntax checks. The HWH parses as XML and declares the inline `video_sobel_0` module. This is static archive verification, not execution on a board or validation of performance claims.

The earlier heuristic scan found no matches for the tested credential patterns. `base_hw06.hwh` includes two original Windows user-directory references to IP documentation; these are retained unchanged. Images include webcam captures of a hand. Binary content was not exhaustively audited for hidden metadata. The largest original file is 4,045,672 bytes, so no large-file storage is needed for this submission.
