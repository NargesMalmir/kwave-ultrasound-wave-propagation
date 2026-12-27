# Medical Imaging — Project: 2D Acoustic Wave Propagation in Multi-Layer Phantoms (k-Wave)

A 2D numerical simulation of ultrasonic wave propagation, reflection, and acoustic impedance mismatch across heterogeneous biological media using **MATLAB** and the **k-Wave Toolbox** (`kspaceFirstOrder2D`).

## Simulation Setup
* **Computational Domain:** $10 \times 10\text{ mm}$ ($200 \times 200$ grid, $\Delta x = \Delta y = 50\ \mu\text{m}$, $\Delta t = 5\text{ ns}$).
* **Initial Pressure Source:** Circular disc source at $(5\text{ mm}, 1\text{ mm})$ with radius $50\ \mu\text{m}$ and initial pressure $p_0 = 20\text{ Pa}$.
* **Sensor Array:** 50-element circular receiver array centered at $(5\text{ mm}, 5\text{ mm})$ with radius $4\text{ mm}$, with detailed waveform analysis at:
  * **Receiver 1:** $(5\text{ mm}, 1\text{ mm})$ — co-located with the source.
  * **Receiver 2:** $(5\text{ mm}, 9\text{ mm})$ — positioned $8\text{ mm}$ above the source.

### Medium Acoustic Properties
| Medium | Sound Speed $c$ (m/s) | Density $\rho$ (kg/m³) |
| :--- | :---: | :---: |
| **Water** | 1480 | 1000 |
| **Bone** | 1540 | 1500 |
| **Air** | 340 | 1.2 |

## Simulated Phantom Scenarios & Key Observations

### 1. Two-Layer Water–Bone Phantom (`FinalQ1.m`)
* **Geometry:** Water ($5\text{ mm}$) | Bone ($5\text{ mm}$), simulated for $N_t = 2000$ steps ($10\ \mu\text{s}$).
* **Findings:** Captures spherical wavefront propagation across the 50-sensor ring. Receiver 2 records a clean, high-amplitude outgoing bipolar pulse at $t \approx 2.105\ \mu\text{s}$ (peak $\approx 0.98\text{ Pa}$), whereas Receiver 1 captures delayed reflected components returning at $t \approx 4.74\ \mu\text{s}$ (peak $\approx 0.58\text{ Pa}$).

### 2. Three-Layer Bone–Air–Water Phantom (`FinalQ2.m`)
* **Geometry:** Bone ($2\text{ mm}$) | Air ($5\text{ mm}$) | Water ($3\text{ mm}$), simulated for $N_t = 10000$ steps ($50\ \mu\text{s}$).
* **Findings:** The severe acoustic impedance mismatch at the bone–air boundary causes near-total reflection. Receiver 1 records a strong initial reflected pulse around $t \approx 10.49\ \mu\text{s}$ followed by repeated reverberation bursts ($28\text{–}40\ \mu\text{s}$), while Receiver 2 records an initial arrival at $t \approx 9.27\ \mu\text{s}$ with decaying subsequent oscillations.

### 3. Three-Layer Bone–Air–Bone Cavity (`FinalQ3.m`)
* **Geometry:** Bone ($2\text{ mm}$) | Air ($6\text{ mm}$) | Bone ($2\text{ mm}$), simulated for $N_t = 10000$ steps ($50\ \mu\text{s}$).
* **Findings:** Both bone–air interfaces act as near-perfect acoustic mirrors, trapping wave energy inside the central air cavity. Receiver 2 captures a clean direct pulse at $t \approx 9\text{–}10\ \mu\text{s}$ followed by periodic echoes, while Receiver 1 detects delayed returning reflections starting around $t \approx 21\text{–}22\ \mu\text{s}$ with sustained oscillatory reverberations.

## Repository Structure
* `FinalQ1.m` — Water–Bone phantom simulation and sensor array visualization.
* `FinalQ2.m` — Bone–Air–Water phantom simulation and reverberation analysis.
* `FinalQ3.m` — Bone–Air–Bone cavity simulation and trapped-wave echo analysis.
* `Report_810101502_4.pdf` — Full technical report with phantom geometries, wavefront snapshots, 50-sensor sinograms, and receiver waveform analysis.

## Tools & Requirements
* **MATLAB**
* **k-Wave Toolbox** (for 2D acoustic wave propagation)
```[cite: 340, 344, 345, 349, 350, 352, 353, 355, 356, 357, 358]

