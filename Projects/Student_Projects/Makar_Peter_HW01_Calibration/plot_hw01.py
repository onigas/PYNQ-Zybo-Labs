import csv
import matplotlib.pyplot as plt

with open("hw01_results.csv", newline="", encoding="utf-8-sig") as f:
    rows = list(csv.DictReader(f))

x = [int(r["Sample index"]) for r in rows]
raw = [int(r["Raw input"]) for r in rows]
fpga = [int(r["FPGA calibrated"]) for r in rows]
ref = [int(r["Python reference"]) for r in rows]

fig, ax1 = plt.subplots(figsize=(13, 6))

ax1.plot(x, raw, label="Raw input", linewidth=1.5)
ax1.set_xlabel("Sample index")
ax1.set_ylabel("Raw input (0-255)")
ax1.set_ylim(0, 270)
ax1.grid(True, alpha=0.25)

ax2 = ax1.twinx()
ax2.plot(x, fpga, label="FPGA calibrated", linewidth=1.5)
ax2.plot(x, ref, "--", label="Python reference", linewidth=1.5)
ax2.set_ylabel("Calibrated output")

lines1, labels1 = ax1.get_legend_handles_labels()
lines2, labels2 = ax2.get_legend_handles_labels()
ax1.legend(lines1 + lines2, labels1 + labels2, loc="upper right")

plt.title("HW-01 Sensor Calibration (A=2, C=100)")
plt.tight_layout()
plt.savefig("hw01_plot.png", dpi=150)
plt.show()