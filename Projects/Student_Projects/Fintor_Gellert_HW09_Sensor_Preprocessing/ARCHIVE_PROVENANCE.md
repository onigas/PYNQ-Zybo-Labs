# Archive provenance

- **Student:** Fintor Gellert (identified by the course instructor)
- **Submission:** HW09_PojectWork.7z, supplied by the instructor
- **Archived:** 2026-12-08
- **Scope:** all 31 original files, preserving bytes and relative paths; only the outer `HW09_PojectWork/` container is replaced by this archive directory
- **Source archive SHA-256:** `eed5326bb54a01669c36671ce096ffbf9218c3eddc914e6a18feb9210a5a8f33`
- **Verification:** 7-Zip integrity test passed; each extracted file's size and CRC32 match the archive listing; SHA-256 hashes match the published copies. See [ARCHIVE_MANIFEST.json](ARCHIVE_MANIFEST.json).

## Provenance and reuse

This is an instructor-provided student submission, not a GitHub repository import. No explicit license or author redistribution permission was included in the archive. No license is inferred or added. The build script refers to the course Lab07 design; preserve existing comments and attribution. This archive does not independently establish authorship of every component.

## Static checks and limitations

Both notebooks parse as JSON; their code cells and `tools/dma_threshold.py` pass Python syntax checks. The HWH parses as XML and declares `axi_dma_0`, `threshold_axis_0`, and `threshold_gpio`. No hardware execution, RTL simulation, synthesis, or independent benchmark validation was performed.

The heuristic scan found no matches for the tested GitHub-token, AWS-access-key, private-key-header, or secret-assignment patterns. A local Windows path remains in a comment in `hardware/build_hw09.tcl`; it points to the original course Lab07 script and is retained unchanged. These checks are not an exhaustive audit of binary or embedded content.

The archive contains 12,232,618 bytes of original files; the largest is the 4,045,676-byte bitstream. No original file requires large-file storage.

## Build naming discrepancy

`hardware/build_hw09.tcl` creates a project named `lab07_dma_threshold` and copies its outputs to `hardware/output/lab07.bit` and `hardware/output/lab07.hwh`. The submitted runtime driver expects `overlays/hw09_accelerator.bit` and `overlays/hw09_accelerator.hwh`, both already supplied. If rebuilding, the resulting pair must be copied under those expected runtime names. The original script is unchanged.
