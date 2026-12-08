# Project requirements baseline

[Wiki 目錄](README.md) · [System architecture](ARCHITECTURE.md) · [Safety plan](SAFETY_AND_COMPLIANCE.md)

- Document owner: Codex / system architecture
- Baseline: v0.3-draft
- Last updated: 2026-12-08
- Status vocabulary: `Draft`, `Proposed`, `Accepted`, `Verified`, `Deferred`

This document is the authoritative product-level requirement set. Numeric values not supplied by the project owner remain explicit TBDs; candidate values are not automatically requirements.

On this page: [Mission](#mission-and-scope) · [Requirements](#product-requirements) · [Open decisions](#open-decisions-required-before-topology-freeze) · [DUT calibration](#dut-calibration-and-reference-instruments) · [Regional supply references](#regional-supply-references-for-out-003-and-out-004) · [Calculations](#baseline-calculations-to-retain)

## Mission and scope

Design a programmable single-phase AC source to reproduce mains conditions while capturing power measurements from a device under test (DUT) for calibration. The first representative load is the MEAN WELL XLG-75-L-AB LED driver used with the DUT. The supply sets and holds the test conditions. A suitable external reference instrument measures the actual conditions and electrical quantities at the defined DUT boundary. Operator safety and fault containment take precedence over source or measurement accuracy.

### In scope

- Programmable single-phase sine-wave output for common 50/60 Hz low-voltage mains and supply tolerances. The steady-state design targets are 90–270 Vrms and 42–65 Hz.
- Up to a provisional 1 kVA continuous output rating.
- High crest-factor / capacitive-input loads and the specified LED-driver inrush event.
- Galvanically isolated, programmable control and monitoring.
- Steady-state DUT calibration data collection with external reference instruments and a separate inrush qualification.
- Protection, fault logging, safe output disconnect, and verification fixtures.

### Out of scope for this baseline

- Regenerative power flow back to the utility.
- Three-phase output.
- Commercial/industrial mains profiles above the current output envelope, including 277 V and 347 V lighting service. Evaluate these separately if they enter the target load list.
- Arbitrary waveform generation, DC output, or harmonics/interharmonics test profiles unless later accepted.
- Compliance claims before accredited review and testing.

## Product requirements

### System behavior

| ID | Requirement | Status | Verification concept |
|---|---|---|---|
| SYS-001 | The equipment shall generate a programmable, single-phase AC output independent of the local input nominal voltage. | Draft | System test across rated input matrix |
| SYS-002 | The design shall use explicit hazardous-primary, isolated-high-voltage, output, SELV-control, and protective-earth domains. | Draft | Schematic/PCB safety review |
| SYS-003 | Loss of control firmware, communications, or auxiliary power shall transition the output to a defined safe-off state. | Draft | Fault-injection test |

### Output and power

| ID | Requirement | Status | Verification concept |
|---|---|---|---|
| OUT-001 | Factory/user presets shall include 100 V / 50 Hz, 110 V / 60 Hz, 120 V / 60 Hz, and 230 V / 50 Hz. | Accepted | Automated preset test |
| OUT-002 | 220 V / 50 Hz and 240 V / 50 Hz presets are candidate requirements pending confirmation. | Proposed | Stakeholder review |
| OUT-003 | Programmable steady-state output voltage shall cover 90–270 Vrms inclusive throughout the `OUT-004` frequency range, subject to the rated load envelope. Voltage resolution and accuracy are TBD. Output OFF is a separate state. | Draft | Calibrated voltage sweep at frequency endpoints and nominal frequencies |
| OUT-004 | Programmable steady-state output frequency shall cover 42–65 Hz inclusive, independently of the voltage setting. Frequency resolution and accuracy are TBD. | Draft | Frequency sweep at voltage endpoints and nominal voltages |
| OUT-005 | The waveform target is sinusoidal. THD, amplitude accuracy, load regulation, transient response, and DC offset limits are TBD and shall be closed before topology freeze. | Draft | Power analyzer tests |
| PWR-001 | The provisional maximum continuous output rating is 1,000 VA. Required ambient temperature, duration, derating, and power-factor envelope are TBD. | Accepted | Thermal/full-load test |
| PWR-002 | Define the allowable continuous current and VA across the output voltage and frequency ranges, including load type and thermal derating. Delivering 1 kVA at 90 Vrms would require about 11.11 Arms. | Draft | Current/VA rating matrix and worst-case thermal test |

See the [regional supply references](#regional-supply-references-for-out-003-and-out-004) for the output range and verification points.

### Inrush

| ID | Requirement | Status | Verification concept |
|---|---|---|---|
| INR-001 | At 230 Vrms output, the design shall accommodate a cold-start load pulse of 50 A peak with a nominal 300 µs width at 50% of peak current. The project target is based on the typical XLG-75-L-AB rating. | Accepted | Characterized DUT event and a separate defined pulse-load qualification |
| INR-002 | Define the qualification waveform and tolerances, DUT and load state, turn-on phase, off-time, source and fixture impedance, repetition rate, voltage sag and recovery limits, trip behavior, and lifetime cycle count. | Draft | Simultaneous DUT voltage/current capture and fixture correlation |

The [XLG-75-L-AB source data](#dut-calibration-and-reference-instruments) and [fixture safety plan](SAFETY_AND_COMPLIANCE.md#calibrating-the-dut-safely) support this qualification.

### Mains input

| ID | Requirement | Status | Verification concept |
|---|---|---|---|
| IN-001 | Input voltage/frequency range is TBD. Universal 90–264 Vac, 47–63 Hz is an architecture candidate, not yet an accepted rating. | Proposed | Input matrix test |
| IN-002 | Input connector, branch-circuit expectation, input current, leakage current, inrush, power factor, efficiency, and harmonic limits shall be defined before input-stage freeze. | Draft | Design review + compliance test |

### Control and measurement

| ID | Requirement | Status | Verification concept |
|---|---|---|---|
| CTRL-001 | A documented command interface shall set output voltage, frequency, output enable, and protection limits, and shall read measurements, status, and fault history. | Draft | Protocol conformance tests |
| CTRL-002 | The application command model shall be SCPI-like and transport-independent. USB CDC is the MVP candidate; Ethernet and isolated RS-485 remain open. | Proposed | Interface review / automated tests |
| CTRL-003 | Remote commands shall not bypass hardware protection or safety interlocks. | Draft | Negative/fault tests |
| MEAS-001 | The unit shall provide output RMS voltage, RMS current, active power, apparent power, and frequency readings for regulation, operation, or diagnostics as applicable. Set accuracy, bandwidth, and update rate for those roles. | Draft | Reference comparison for declared operational limits |
| MEAS-002 | Derive DUT calibration data from a suitable external reference at the same electrical boundary and stable measurement interval as the DUT reading. Record actual voltage/frequency, load and operating state, meter/sensor ranges, calibration status, and the applicable uncertainty. | Draft | Recorded reference comparison over the agreed DUT calibration points |

See the [candidate command model](INTERFACE_CONTROL.md#programmable-command-model-candidate) and [DUT calibration notes](#dut-calibration-and-reference-instruments).

### Protection and safety

| ID | Requirement | Status | Verification concept |
|---|---|---|---|
| PROT-001 | Minimum protection set: input overcurrent, DC-link over/undervoltage, output overvoltage, output overcurrent/short circuit, overtemperature, fan failure if applicable, and welded/stuck output-switch detection. | Draft | Fault-injection matrix |
| PROT-002 | Output enable shall require deliberate command and satisfied interlocks; power-up default is output disabled. | Draft | State-machine tests |
| SAFE-001 | Accessible control interfaces shall remain SELV and galvanically isolated from hazardous power domains. | Draft | Insulation review/test |
| SAFE-002 | Protective-earth continuity, enclosure bonding, discharge time, insulation coordination, and accessible-output strategy shall be resolved before mechanical/electrical release. | Draft | Safety review and type tests |
| SAFE-003 | PCB clearances/creepage shall be derived from the selected safety standard, working voltage, impulse category, pollution degree, material group, altitude, coating, and insulation type; provisional KiCad rules are not approval. | Draft | Insulation coordination worksheet |
| SAFE-004 | Preserve protective earth, isolation, enclosure barriers, hardware interlocks and fault protection in all measurement modes. Treat instruments, sensors, probes, and host connections as part of the measurement setup's safety review. | Accepted | Review of the complete fixture, ratings, and grounding paths |
| DIAG-001 | Faults shall latch or auto-retry only according to a reviewed hazard analysis and shall be observable locally and remotely. | Draft | Fault-state tests |
| MAINT-001 | Calibration data and firmware/hardware revisions shall be traceable. | Draft | Configuration audit |

See the [safety evidence](SAFETY_AND_COMPLIANCE.md#required-safety-artifacts-before-topology-freeze) and [human review gates](SAFETY_AND_COMPLIANCE.md#human-review-gates).

## Open decisions required before topology freeze

| Decision | Owner | Closure evidence |
|---|---|---|
| Intended input rating and maximum branch current | Project owner + system architect | Accepted `IN-001/002` matrix |
| Output isolation/accessibility category and terminal type | Safety reviewer | Hazard analysis + applicable-standard decision |
| Output voltage/frequency resolution and accuracy, THD, and continuous current/VA derating across the specified ranges | Project owner + system architect | Accepted output performance and load-rating matrix |
| Inrush pulse definition and repetition/lifetime | Project owner + validation | Fixture waveform and pass/fail limits |
| DUT calibration quantities, operating points, allowable error, reference uncertainty and CT configuration | Project owner + validation | Agreed calibration matrix and reference-instrument suitability evidence |
| Size/weight/noise/cost targets | Project owner | Product constraints table |
| Communications transports and cybersecurity/update needs | Project owner + firmware | Accepted interface ADR |
| Operating environment, altitude, pollution degree, overvoltage category | Safety reviewer | Insulation coordination worksheet |
| Applicable regional certifications and markets | Project owner | Compliance plan |

## DUT calibration and reference instruments

- **Define the measurement boundary first.** Compare the DUT with the reference at the same point. Include or exclude the controller's own consumption consistently. Capture each stable operating state, including load setting and dimming level where relevant. Log actual voltage and frequency at the DUT, along with the DUT and reference readings, averaging interval and instrument/sensor configuration.
- **ADTEK APM-EMA** is a candidate for steady-state active power (W), apparent power (VA) and power factor (PF). The datasheet lists 20–400 V L–N, 45–65 Hz, 0.5% active-power accuracy and a current measurement range of 1–120% of CT rated current. Validate the compatible 333 mV CT, ratio, phase error and accuracy at the expected load. For example, a 50 A CT would put 0.45 Arms below the 1% measurement floor. Check CT and fixture transient ratings separately. Use another reference for frequency points below 45 Hz and a qualified power analyzer if active-power data are required there. [ADTEK APM-EMA datasheet, p. 2](https://www.adtek.com.tw/uploads/root/A.Manual_TC-2023/A2-PowerMeter/A2-DataSheet/A22-05-APM-EMA-DataSheet-TC-V10-250910.pdf#page=2)
- **Keithley DMM6500** is a candidate for independent RMS voltage and frequency checks on a reviewed setup. Multiplying separately measured V and A gives VA. Active power in W is the time average of instantaneous voltage times instantaneous current. Keep the DMM's series current terminals out of the 50 A cold-start path. Use a suitable power analyzer or meter/CT combination for steady-state W. [Tektronix DMM6500 datasheet](https://download.tek.com/datasheet/1KW-61315-1_DMM6500_Datasheet_050924.pdf) · [Yokogawa power measurement fundamentals](https://tmi.yokogawa.com/library/resources/fundamentals/how-to-measure-electrical-power/)
- **XLG-75-L-AB** belongs to the XLG-75-L family. MEAN WELL lists 100–305 Vac and 47–63 Hz, with output-load derating conditions. Use the overlap with the source envelope for normal DUT calibration. Use a separate suitably rated load to qualify the source corners outside the driver's input ratings. An XLG-75-L sample test report gives 31.8 A and 260 µs at 230 Vac / 50 Hz under its test conditions. Treat 50 A / 300 µs as the project design target and record each actual DUT waveform separately. [MEAN WELL XLG-75 datasheet](https://www.meanwell.com/Upload/PDF/XLG-75/XLG-75-SPEC.PDF#page=3) · [XLG-75-L test report, distributor copy](https://www.simpex.ch/wp-content/uploads/2021/06/XLG-75-L-rpt.pdf#page=4) · [IEC 63129 lighting inrush measurement](https://webstore.iec.ch/en/publication/110130)

The first calibration trial can use a commercial programmable AC source and an enclosed, reviewed fixture. Its purpose is to establish repeatability, meter/sensor suitability, and the measurement uncertainty needed for DUT calibration. Capture the fast inrush event separately with suitably rated voltage and pulse-current instrumentation and a common time base. [NIST guidance on metrological traceability](https://www.nist.gov/calibrations/traceability)

## Regional supply references for OUT-003 and OUT-004

The comparison uses voltage available to a single-phase load, including common split-phase services. The references describe local supply conditions and use different measurement windows and categories. Use the local values for regional test points and the design endpoints for the source's own range verification.

| Market or supply example | Nominal output to emulate | Representative supply voltage | Frequency reference |
|---|---|---|---|
| Japan | 100 V / 50 or 60 Hz | 95–107 V for the 100 V class, based on 101 V ±6 V | 50 Hz east and 60 Hz west. [Kansai Transmission and Distribution: voltage](https://www.kansai-td.co.jp/faq/7/1/q10031412.html), [frequency](https://www.kansai-td.co.jp/english/home/guide/article-01.html) |
| Taiwan | 110 or 220 V / 60 Hz | ±5% for lighting and mixed circuits, ±10% for power and heating circuits | 57.6–62.4 Hz at 60 Hz ±4%. [Electricity Supply Voltage and Frequency Standards, arts. 3–4](https://law.moj.gov.tw/LawClass/LawAll.aspx?pcode=J0030017) |
| United States, LADWP service example | 120 or 240 V / 60 Hz | Desirable 114–126 V or 228–252 V. Acceptable 110–127 V or 220–254 V | 60 Hz nominal. [LADWP service voltage guidelines, Table I](https://www.ladwp.com/who-we-are/power-system/power-quality/standards-guidelines) |
| Brazil, selected distribution systems | 127, 220 or 254 V / 60 Hz | Adequate 117–133 V, 202–231 V, or 234–267 V respectively. The 254 V class also has an upper precarious band through 269 V | 60 Hz nominal. [ANEEL PRODIST Module 8, Annex 8.A, Tables 4–6](https://www2.aneel.gov.br/cedoc/aren2021956_prodist_modulo_8_v13.pdf#page=65), [frequency provisions](https://www2.aneel.gov.br/cedoc/aren2021956_prodist_modulo_8_v13.pdf) |
| China | 220 V / 50 Hz | 198–235.4 V for single-phase service under normal conditions | 50 Hz nominal. [NDRC electricity supply rules](https://zfxxgk.ndrc.gov.cn/web/iteminfo.jsp?id=20347) |
| South Korea | 220 V / 60 Hz | 207–233 V | 59.8–60.2 Hz. [KEPCO power quality reference](https://home.kepco.co.kr/kepco/front/html/WZ/2023_11_12/sub1_4.html) |
| Europe, EN 50160 reference | 230 V / 50 Hz | 207–253 V using the general ±10% reference | Synchronous grid 49.5–50.5 Hz for 99.5% of the year, with a wider 47–52 Hz band. The nonsynchronous grid clause has a wider 42.5–57.5 Hz band. These are 10-second mean frequency limits. [EN 50160:2022, §§4.2.1–4.2.2](https://cdn.standards.iteh.ai/samples/71003/490b981fbec343edb9db83f8ce4b2b3d/SIST-EN-50160-2023.pdf#page=14) |
| Qatar | 240 V / 50 Hz | 225.6–254.4 V for 240 V ±6% | 50 Hz nominal. [KAHRAMAA Low Voltage Electricity Wiring Code, §1.4](https://www.km.qa/CustomerService/ServiceRegulations/ELECTRICTY%20WIRING%20CODE%202018.pdf#page=7) |
| Kenya | 240 V / 50 Hz distribution example | Low voltage tolerance is ±6% urban and ±10% rural. At 240 V the wider range is 216–264 V | 49.5–50.5 Hz under normal conditions. [Kenya National Distribution Grid Code, chapters 6 and 9](https://epra.go.ke/sites/default/files/Documents/Kenya1-National-Distribution-Grid-Code-KNDC-March-2024-.pdf#page=154) |
| Fiji | 240 V / 50 Hz | 225.6–254.4 V for 240 V ±6% | 49–51 Hz. [Fiji Electricity Regulations, §§5–6](https://fccc.gov.fj/wp-content/uploads/2019/10/LN-8890-Electricity-Regulations-2019-3.pdf#page=7) |

### Selection and verification

- **90 Vrms** retains the requested low-line test point at 100 V minus 10%. Japan's 100 V class has a 95 V supply floor in the reference above.
- **270 Vrms** covers the regional 254 V case through 267 V and rounds above its 269 V precarious-band upper edge. It also covers a 240 V load test at +10% (264 V).
- **42–65 Hz** rounds down past the 42.5 Hz nonsynchronous 50 Hz case and provides margin above Taiwan's 62.4 Hz limit. This is a steady-state envelope. Short-duration grid disturbances, dips, and interruption waveforms would need their own test profiles.
- Verify the four combinations of output voltage and frequency endpoints within the specified load envelope, plus representative nominal and tolerance-edge points. Use `OUT-001` for required presets. Regional reference points can also be programmed directly.

If the project targets 277 V commercial LED drivers, review the upper endpoint before topology freeze. For example, LADWP lists up to 293 V for its 277 V service. A 300 V output ceiling would cover that example and would require a separate power-stage and insulation assessment. [LADWP service voltage guidelines](https://www.ladwp.com/who-we-are/power-system/power-quality/standards-guidelines), [Acuity Brands LED driver input ratings](https://www.acuitybrands.ca/resources/featured-technologies/led-drivers)

## Baseline calculations to retain

- `1,000 VA / 90 Vrms ~= 11.11 Arms` if full output is specified at 90 V. The allowable continuous current and VA at this point are TBD under `PWR-002`.
- `1,000 VA / 230 Vrms ~= 4.35 Arms` at 230 V, excluding crest factor and transient current.
- A rectangular approximation of the specified pulse gives `I^2 t = 50^2 * 300 us = 0.75 A^2s`; real qualification must use the actual waveform and repetition profile.
- A 270 Vrms sine wave reaches about 382 V peak before transient or regulation margin. Review the high-voltage/low-frequency corner, including transformer V/Hz for any line-frequency option.

These are sanity checks, not component ratings.
