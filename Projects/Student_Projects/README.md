# Student Projects

Student-submitted hardware–software co-design projects for the PYNQ/Zybo course. This directory archives student submissions while acknowledging their authors and original repositories. Submissions are not automatically verified as working on all board revisions or PYNQ releases.

| Student | Project | Original GitHub repository | Archive | Notes |
| --- | --- | --- | --- | --- |
| Horváth Alpár | HW-11 — Matrix Operations Accelerator | [Source](https://github.com/Alpo96/HW-11-Matrix-Operations-Accelerator-Project) | [Horvath_Alpar_Matrix_Operations](Horvath_Alpar_Matrix_Operations/) | Verified: 3/3 original files (unchanged); Lab06 runtime overlays added; [setup](Horvath_Alpar_Matrix_Operations/RUNTIME_SETUP.md) |
| Karacs Dávid | Real-Time Spectrum Analyzer / Music Visualizer | [Source](https://github.com/Kdavid013/zybo-pynq-music-visualizer) | [Karacs_David_Music_Visualizer](Karacs_David_Music_Visualizer/) | Verified: 814/814 original files, including all tracked Vivado outputs |
| Mashalov Rasulbek | FIR Accelerator Adaptation | [Source](https://github.com/rasuldeb25/dev/tree/main/codesignProject) | [Mashalov_Rasulbek_FIR_Accelerator](Mashalov_Rasulbek_FIR_Accelerator/) | Verified: 3/3 original files; hardware pair also copied beside notebook; [setup](Mashalov_Rasulbek_FIR_Accelerator/RUNTIME_SETUP.md) |
| Makár Péter | HW01 — Calibration | [Source](https://github.com/makarpeter98/hardver_szoftver_hw01) | [Makar_Peter_HW01_Calibration](Makar_Peter_HW01_Calibration/) | Verified: 5/5 original files; Lab06 runtime overlay added; [setup](Makar_Peter_HW01_Calibration/RUNTIME_SETUP.md) |
| Papp Adam | HW-06 — Sobel Edge Detection & Image Compositing | ZIP submission; [reference design](https://github.com/Adhiraj4/Sobel-Edge-detection-and-inference-based-Image-Compositing-using-Vitis-HLS-for-Pynq-Z2-FPGA) | [Papp_Adam_HW06_Sobel](Papp_Adam_HW06_Sobel/) | Verified: 15/15 original files; PYNQ-Z2; [provenance](Papp_Adam_HW06_Sobel/ARCHIVE_PROVENANCE.md) |
| Fintor Gellert | HW-09 — FPGA Sensor Data Preprocessing & Heterogeneous Benchmarking | 7z submission | [Fintor_Gellert_HW09_Sensor_Preprocessing](Fintor_Gellert_HW09_Sensor_Preprocessing/) | Verified: 31/31 original files; PYNQ-Z2; English/Hungarian notebooks |

## Provenance and reuse

Each project is credited to its original author. Original files are intended to remain unchanged; any archive-specific notes are recorded separately. Public visibility does not itself constitute an open-source license. Check each repository's license or obtain permission from the author before redistribution or reuse.

## Archive status

The first four GitHub submissions contain all **825/825 tracked source files**, verified on 2026-12-08 against the pinned source commits in [IMPORT_MANIFEST.json](IMPORT_MANIFEST.json). All 11 previously archived student files were already byte-identical; 814 missing files were added. Existing ARCHIVE_PROVENANCE.md files are unchanged. Additional student projects may be added. Verification establishes archive integrity, not hardware functionality. See [IMPORT_VERIFICATION.md](IMPORT_VERIFICATION.md) for permissions, sensitive-file findings, and size checks.

Papp Adam's ZIP submission adds **15/15 original files**, verified against the supplied archive on 2026-12-08. Before the supplementary presentations received on 2026-12-09, the collection contained **871 original student-submission files across six projects**, excluding archive metadata. See its [manifest](Papp_Adam_HW06_Sobel/ARCHIVE_MANIFEST.json) and [provenance](Papp_Adam_HW06_Sobel/ARCHIVE_PROVENANCE.md).

Fintor Gellert's 7z submission adds **31/31 original files**, verified on 2026-12-08. Its outer archive folder was replaced by the student project directory; all internal paths and original bytes are preserved. See [provenance](Fintor_Gellert_HW09_Sensor_Preprocessing/ARCHIVE_PROVENANCE.md) and [manifest](Fintor_Gellert_HW09_Sensor_Preprocessing/ARCHIVE_MANIFEST.json).

## Runtime resource additions

On 2026-12-08, eight additional hardware-file copies were added: four Lab06 files for Horvath, two Lab06 files for Makar, and two FIR files beside Mashalov's notebook. These are separate from the 871 original submission files. All original student files, provenance records, and original import manifests are unchanged. See [RUNTIME_RESOURCES_MANIFEST.json](RUNTIME_RESOURCES_MANIFEST.json) for source commits and SHA-256 hashes, and each project's RUNTIME_SETUP.md for launch instructions. Path/integrity verification does not establish successful hardware execution.

## Presentation coverage — verified 2026-12-09

All six students now have a separate presentation. The two supplementary PowerPoint files were supplied by the instructor and copied unchanged; their hashes are recorded in [PRESENTATION_IMPORT_MANIFEST.json](PRESENTATION_IMPORT_MANIFEST.json). Earlier import manifests remain historical records of the initial submissions. These two additions bring the student-submitted file count from 871 to **873**, excluding archive metadata and the eight additional runtime-resource copies.

| Student | Presentation | Slides / pages |
| --- | --- | ---: |
| Horváth Alpár | [PowerPoint (English)](Horvath_Alpar_Matrix_Operations/Matrix%20Operations%20Accelerator%20%28Project%29_English.pptx) | 9 |
| Karacs Dávid | [PowerPoint](Karacs_David_Music_Visualizer/Real-Time%20Spectrum%20Analyzer%20on%20Zybo%20and%20PYNQ-Z2.pptx) | 13 |
| Mashalov Rasulbek | [PowerPoint](Mashalov_Rasulbek_FIR_Accelerator/fir_ppt_final.pptx) | 18 |
| Makár Péter | [PowerPoint](Makar_Peter_HW01_Calibration/HW01_prezentacio.pptx) | 5 |
| Papp Adam | [PDF](Papp_Adam_HW06_Sobel/HW06_Presentation.pdf) | 13 |
| Fintor Gellert | [English PDF](Fintor_Gellert_HW09_Sensor_Preprocessing/presentation/HW09_presentation_EN.pdf), [Hungarian PDF](Fintor_Gellert_HW09_Sensor_Preprocessing/presentation/HW09_eloadas.pdf); LaTeX sources included | 9 each |
