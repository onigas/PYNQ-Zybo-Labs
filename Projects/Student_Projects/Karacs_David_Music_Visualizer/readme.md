# Real-Time Audio Spectrum Analyzer (Zybo & PYNQ-Z2)

A distributed, hardware-accelerated real-time audio player and 32-band spectrum analyzer built across two Xilinx Zynq-7000 SoC FPGA boards (**Digilent Zybo** and **TUL PYNQ-Z2**). 

The **Zybo** acts as the audio processing and DSP node—decoding MP3 files, streaming I2S audio to the onboard SSM2603 codec, computing a 1024-point FFT in the FPGA programmable logic (PL), and streaming the processed spectrum over Ethernet (UDP). The **PYNQ-Z2** acts as the visualization node—receiving the spectrum packets and rendering a real-time 720p HDMI display via Video DMA (VDMA).

---

## System Architecture

```text
+-----------------------------------------------------------------------+
|                        DIGILENT ZYBO (Zynq-7010)                      |
|                                                                       |
|  [PS: Python / PYNQ]                                                  |
|   ├── MP3 Decoding (PyAV) & Ping-Pong Buffer Management               |
|   ├── SSM2603 Codec Configuration (I2C)                               |
|   ├── 32-Band Log Binning & Attack/Decay Temporal Smoothing           |
|   └── UDP Packet Streaming (Port 5005) ───────────────────────┐       |
|         ▲                     │                               │       |
|         │ (AXI DMA 1)         ▼ (AXI DMA 0)                   │       |
|  [PL: Custom Vivado Overlay]                                  │       |
|   ├── AXI4-Stream Broadcaster                                 │       |
|   │    ├──► Custom I2S Transmitter (12.288 MHz MCLK) ──► Audio Out    |
|   │    └──► Xilinx XFFT v9.1 (1024-pt, Pipelined) ───┐        │       |
|   └── AXI GPIO (Onboard Pushbuttons)                 │        │       |
+------------------------------------------------------┼────────┼-------+
                                                       │        │
                                             (FFT Data)│        │ (Ethernet / UDP)
                                                       ▼        ▼
+-----------------------------------------------------------------------+
|                         TUL PYNQ-Z2 (Zynq-7020)                       |
|                                                                       |
|  [PS: Python / PYNQ]                                                  |
|   └── Non-blocking UDP Socket (Buffer Draining for Low Latency)       |
|         │                                                             |
|         ▼                                                             |
|  [PL: PYNQ BaseOverlay]                                               |
|   └── OpenCV Frame Generation ──► AXI VDMA ──► HDMI Out (1280x720)    |
+-----------------------------------------------------------------------+
```

---

## Key Features

### Hardware-Accelerated Audio & DSP (Zybo)
* **Zero-Copy Ping-Pong Buffering:** Continuous, glitch-free audio playback using double-buffered contiguous CMA memory (`pynq.allocate`) and AXI DMA.
* **Custom I2S Interface:** Dedicated Programmable Logic I2S transmitter clocked at $12.288\text{ MHz}$ driving the onboard Analog Devices SSM2603 audio codec ($48\text{ kHz}$, 16-bit stereo).
* **Hardware 1024-Point FFT:** Offloads frequency-domain transformation to a pipelined Xilinx Fast Fourier Transform (`xfft_0`) IP core using `AXI4-Stream Broadcaster` to split audio samples simultaneously to the DAC and FFT engine.
* **Physical & Keyboard Controls:** Supports hardware pushbuttons via `AXI GPIO` (with $400\text{ ms}$ debounce) as well as interactive terminal keyboard controls for playback management.

### Signal Conditioning & Low-Latency Networking
* **Perceptual Frequency Mapping:** Maps linear FFT bins ($0\text{--}24\text{ kHz}$) into **32 logarithmic bands** ($30\text{ Hz}\text{--}16\text{ kHz}$) with frequency-dependent gain compensation.
* **Temporal Ballistics:** Applies asymmetric attack/decay smoothing (fast attack, smooth exponential release) in Python to create natural visual bar movement.
* **Zero-Lag UDP Transport:** Transmits compact 32-byte payloads (`uint8` normalized bar heights) over Ethernet. The receiver drains queued socket packets on every frame to eliminate network buffering latency.

### Real-Time HDMI Visualization (PYNQ-Z2)
* **720p Video Pipeline:** Utilizes the PYNQ `BaseOverlay` HDMI output (`1280x720`, RGBA) driven by AXI VDMA.
* **Dynamic Rendering:** Uses OpenCV to render a responsive, color-graded 32-band visualizer with a dark modern UI, frequency axis ticks, and real-time track status indicators.

---

## Repository Structure

```text
zybo-pynq-music-visualizer/
├── hardware/
│   ├── design_1.tcl                         # Vivado Block Design reconstruction script (Zybo)
│   └── ...                                  # Bitstream (.bit) and Hardware Handoff (.hwh) files
├── notebooks/
│   ├── zybo_audio_fft_sender.ipynb          # Zybo PS application (MP3 decode, DMA, FFT, UDP TX)
│   └── pynq_z2_hdmi_visualizer.ipynb        # PYNQ-Z2 PS application (UDP RX, OpenCV, HDMI TX)
├── docs/
│   └── Real-Time Spectrum Analyzer on Zybo and PYNQ-Z2.pptx  # System architecture presentation
└── README.md
```
*(Note: Adjust the directory paths above if your repository stores the `.ipynb`, `.bit`, `.hwh`, and `.tcl` files in the root folder.)*

---

## Hardware & Software Requirements

### Hardware
1. **Digilent Zybo** (Zynq-7010) with PYNQ image installed + microSD card.
2. **TUL PYNQ-Z2** (Zynq-7020) with PYNQ image installed + microSD card.
3. **Ethernet Connection:** Direct Ethernet cable between Zybo and PYNQ-Z2, or both connected to the same local network switch/router.
4. **Audio Output:** Headphones or speakers connected to the Zybo `HPH OUT` (black) 3.5mm jack.
5. **Display Output:** HDMI monitor connected to the PYNQ-Z2 `HDMI OUT` port.

### Software & Dependencies
* **Vivado Design Suite** (for modifying or rebuilding the Zybo PL overlay).
* **PYNQ Framework** (v2.7 or v3.0+ recommended on both boards).
* **Python Libraries:**
  * `pynq`, `numpy`, `opencv-python` (`cv2`)
  * `av` (PyAV, required on Zybo for MP3 decoding — install via `pip install av`)

---

## Getting Started

### 1. Network Configuration
Ensure both boards can reach each other over Ethernet. If connecting the two boards directly with an Ethernet cable, assign static IPs on the same subnet (e.g., via SSH or Jupyter terminal):
* **Zybo IP:** `192.168.137.10`
* **PYNQ-Z2 IP:** `192.168.137.20`

### 2. Start the Visualizer (PYNQ-Z2)
1. Connect the HDMI monitor to the **PYNQ-Z2** `HDMI OUT` port and power on the board.
2. Open Jupyter Lab on the PYNQ-Z2 (`http://<PYNQ-Z2-IP>:9090`).
3. Open `pynq_z2_hdmi_visualizer.ipynb` and run all cells.
   * The HDMI display will initialize at `1280x720` and display a *"Waiting for audio stream..."* standby screen listening on UDP port `5005`.

### 3. Start the Audio & FFT Engine (Zybo)
1. Upload your `.mp3` files into a `music/` directory next to the Zybo notebook (or update `MUSIC_DIR` in the code).
2. Ensure the Zybo bitstream (`.bit`) and hardware handoff (`.hwh`) files are placed in the path referenced by `Overlay(...)`.
3. Open Jupyter Lab on the Zybo (`http://<ZYBO-IP>:9090`).
4. Open `zybo_audio_fft_sender.ipynb`, verify that `DEST_IP` matches the **PYNQ-Z2 IP address**, and run all cells.

---

## Controls (Zybo)

The Zybo application supports both **onboard hardware pushbuttons** (`BTN0`–`BTN3`) and **keyboard shortcuts** directly inside the Jupyter notebook output cell:

| Input | Hardware Button | Keyboard Key | Action |
| :--- | :---: | :---: | :--- |
| **Previous Track** | `BTN0` | `P` / `Left Arrow` | Restart current track or skip to previous |
| **Play / Pause** | `BTN1` | `Space` | Toggle audio playback and mute/unmute DAC |
| **Next Track** | `BTN2` | `N` / `Right Arrow` | Skip to the next MP3 in the playlist |
| **Stop / Exit** | `BTN3` | `Q` / `Esc` | Safely stop DMA transfers, mute codec, and exit |

---

## Signal Processing Specifications

* **Sample Rate ($f_s$):** $48,000\text{ Hz}$ (Stereo, 16-bit PCM)
* **DMA Chunk Size:** $2048\text{ samples}$ per channel ($42.67\text{ ms}$ frame duration)
* **FFT Resolution:** $N = 1024\text{ points}$ ($\Delta f \approx 46.875\text{ Hz/bin}$), Hanning windowed
* **Frequency Range:** $30\text{ Hz}$ to $16,000\text{ Hz}$ mapped across $32$ logarithmic bands
* **Network Protocol:** Uncompressed UDP datagrams (`32 bytes` per frame @ ~23.4 FPS, `< 6 kbps` bandwidth)
