# XQuant TA Hub v6.0 — 400-Module MT5 Institutional Indicator Benchmark

[![Platform](https://img.shields.io/badge/Platform-MetaTrader%205%20(Build%206380%2B)-blue.svg)](https://www.mql5.com/)
[![Modules](https://img.shields.io/badge/Verified%20Modules-400%20Pure--Buffer-brightgreen.svg)](#)
[![Oracle Alignment](https://img.shields.io/badge/MT5%20C%2B%2B%20Oracle-25%2F25%20Bit--Exact-success.svg)](#)
[![Avg Tick Latency](https://img.shields.io/badge/Avg%20Tick%20Latency-0.31%20%CE%BCs-orange.svg)](#)

Reproducible empirical benchmark logs, mathematical invariant audits, and open-source black-box verification tools for **XQuant TA Hub v6.0**—a 400-module, pure-buffer, zero-DLL quantitative indicator workstation for MetaTrader 5.

---

## 1. Published Empirical Whitepaper Series (MQL5 Official Blog)

Full methodology, closed-bar Oracle reconciliation matrices, and market regime analyses are published across our 4-part technical series on MQL5:

1. **Part 1 — Core Architecture & 25-Oracle Bit-Exact Audit:**  
   [400-Module MT5 Indicator Engine: 5-Suite Zero-Repaint & Bit-Exact Benchmark](https://www.mql5.com/en/blogs/post/783868)
2. **Part 2 — Harmonic Topology & Post-D Volatility Distribution:**  
   [10 Harmonic Patterns on MT5: X-A-B-C-D Geometry & Post-D MFE/MAE Audit](https://www.mql5.com/en/blogs/post/783870)
3. **Part 3 — Session, Killzone & Pivot Rigidity:**  
   [Zero-Slope Killzone, CPR & Gann Rigidity Audit Across 21 MT5 Engines](https://www.mql5.com/en/blogs/post/783871)
4. **Part 4 — Digital Signal Processing & State-Space Filters:**  
   [Classical MA vs. Ehlers DSP & Kalman Filters: MT5 Pareto Benchmark](https://www.mql5.com/en/blogs/post/783872)

### Practical 1+1 Orthogonal Setups & Live Audits

Applied zero-repaint main + sub-window combinations built directly from the free 400-module library:

1. **Kalman Filter (`KLMN`) + `Advanced Vol Osc` (XAUUSD H1):**  
   [Free Non-Repainting Kalman Filter + Vol Osc Setup for MT5 (0.36 µs Audit)](https://www.mql5.com/en/blogs/post/784161)


---

## 2. Executive Benchmark Summary (`XAUUSD H1`, 800 Bars)

Raw output log archived in [Release `v1.0.0` (`ta_hub_bench_20261209_223506_XAUUSD_PERIOD_H1.txt`)](https://github.com/xingducai/XQuant-MT5-400-Indicator-Benchmark/releases/tag/v1.0.0).


| Verification Suite | Scope | Pass Rate | Key Quantitative Metric |
| :--- | :--- | :---: | :--- |
| **Suite 1: Causal Incremental Audit** | All 400 Indicator Modules | `400 / 400` | `MaxDrift = 0.00000000` (Tick-by-Tick vs. Full History) |
| **Suite 2: MT5 Native C++ Oracles** | 25 Core Buffers (incl. Ichimoku 4 lines) | `25 / 25` | `MaxAbsDiff = 0.00000000` / `Pearson_R = 1.000000` |
| **Suite 3: Zero-Slope Rigidity** | 21 Killzone, CPR, Gann & Fib Engines | `21 / 21` | `FlatRatio = 100.0%` with clean `EMPTY_VALUE` breaks |
| **Suite 4: Poison-Data Stress** | 0-Range (`H==L`), 0-Vol, `50x ATR` Gap | `400 / 400` | `0 Crashes` / `0 NaN-Inf` leaks |
| **Suite 5: Live-Tick Latency** | Incremental Tick Execution Profiler | `400 / 400` | **`0.31 μs` average** (`5.50 μs` max on 5-point Harmonics) |

---

## 3. DSP & Kalman Filter Pareto Frontier Snapshot

| Filter Engine | Code | Track RMSE (ATR) | Noise Reduction | Pareto Efficiency | Tick Latency |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **ALMA_ADV** | `ALMA2` | `0.6758` | `80.22%` | **118.70** | `0.30 μs` |
| **GAUSSIAN_FILTER** | `GAUSS` | `0.8166` | `84.78%` | **103.82** | `0.40 μs` |
| **KALMAN_FLT** | `KLMN` | `0.7914` | `79.87%` | **100.92** | `0.10 μs` |
| **BUTTERWORTH_2P** | `BWT2` | `1.2348` | `91.12%` | **73.79** | `0.10 μs` |
| **SUPERSMOOTHER_3P** | `SSMT3` | `1.2736` | `91.94%` | **72.19** | `0.10 μs` |
| **EMA (20)** | `EMA` | `1.5965` | `93.31%` | `58.45` | `0.10 μs` |
| **SMA (20)** | `SMA` | `1.8776` | `94.89%` | `50.54` | `0.40 μs` |

---

## 4. Open-Source Black-Box Auditor (`scripts/BlackBox_Repaint_Latency_Audit.mq5`)

To verify any MetaTrader 5 indicator's closed-bar immutability, `NaN`/`Inf` safety, and execution latency on your own broker feed without requiring source code access:

1. Copy `scripts/BlackBox_Repaint_Latency_Audit.mq5` into your `MQL5/Scripts/` folder and compile in MetaEditor.
2. Attach it to any chart and specify the target indicator name (e.g., `Market\XQuant TA Hub`) via `iCustom`.
3. Inspect the `Experts` tab for closed-bar drift (`MaxDrift`) and `GetMicrosecondCount()` latency diagnostics.

---

## 5. Download & Ecosystem

* **Free Workstation (`XQuant TA Hub v6.0`):** Search **`XQuant TA Hub`** directly inside your MetaTrader 5 terminal **Market** tab (400 pure-buffer indicators, zero DLLs, no EA slot consumption).
* **Commercial Suite & Prop Firm Risk Management:** Visit seller **`xingdu cai`** on MQL5 Market for **XQuant Suite** (multi-chart workspace & watchlist switcher) and **PropGuard 2026** (automated drawdown circuit breaker & consistency-rule risk engine).
