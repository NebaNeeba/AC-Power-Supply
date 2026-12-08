# Safety and compliance plan

[Wiki 目錄](README.md) · [Safety requirements](PROJECT_REQUIREMENTS.md#protection-and-safety) · [Architectural safeguards](ARCHITECTURE.md#architectural-invariants)

## Non-negotiable status

This repository is currently **DO NOT FABRICATE / DO NOT ENERGIZE**. KiCad ERC/DRC success proves only that configured CAD checks passed. It does not demonstrate electrical safety, stability, thermal margin, EMC compliance, or fitness for use.

## Candidate standards (applicability requires professional review)

- IEC 61010-1:2010+A1:2016, safety requirements for measurement, control, and laboratory equipment.
- IEC 61010-2-030:2023 if the product contains external measuring circuits within its scope.
- IEC 61326-1:2020 for EMC of measurement/control/laboratory equipment.
- IEC 61000-3-2:2018+A1:2020+A2:2024 for harmonic current emissions when rated input current is within its scope (up to 16 A per phase).
- Regional deviations, product category, intended markets, and additional EMC/immunity standards remain TBD.

References are starting points, not a compliance declaration:

- https://webstore.iec.ch/en/publication/59769
- https://webstore.iec.ch/en/publication/75915
- https://webstore.iec.ch/en/publication/62793
- https://webstore.iec.ch/en/publication/92799

## Required safety artifacts before topology freeze

- Intended-use and reasonably foreseeable misuse statement.
- Hazard analysis/FMEA covering shock, fire, thermal, mechanical, stored energy, unexpected output, and control/software faults.
- Insulation coordination worksheet: working voltage, transient voltage, overvoltage category, pollution degree, material group/CTI, altitude, insulation type, clearances, creepage, slots/barriers/coating.
- Earthing and accessible-parts strategy, including output floating/bonding decision.
- Input/output overcurrent and disconnect coordination, including fault-current and relay/contact ratings.
- DC-link and output discharge analysis with measured discharge times.
- Thermal model/test plan at low-line input, the 90 Vrms continuous-current corner per `PWR-002`, 230 V rated load, nonlinear LED load, and abnormal conditions. Include the 270 Vrms / 42 Hz operating corner in the electrical stress and magnetics review.
- Protection timing/energy analysis for short circuit and 50 A / 300 us load inrush.
- Fixture safety review for DUT calibration and inrush capture. Include instrument input and common-mode ratings, applicable measurement category, leads and sensors, CT low-current accuracy and pulse ratings, all paths through protective earth and host communications, barriers and de-energized reconfiguration.

## Calibrating the DUT safely

See the [DUT and reference instrument ratings](PROJECT_REQUIREMENTS.md#dut-calibration-and-reference-instruments) and [inrush requirements](PROJECT_REQUIREMENTS.md#inrush) when planning the fixture.

- Start with an enclosed commercial AC source and a reviewed fixture. A qualified technician or power-electronics engineer supervises energized work and verifies safe de-energization before fixture changes.
- Keep protective earth in service on source, fixture and instruments. Use properly rated differential or isolated voltage measurement where a measurement point floats. Check instrument-to-PC ground paths. Ordinary earth-referenced oscilloscope ground clips can short a live node to earth. [Tektronix guidance on floating measurements](https://www.tek.com/en/datasheet/floating-measurements-selection-guide)
- Plan separate steady-state power and fast inrush measurement setups as needed. Keep the DMM6500 current terminals out of the 50 A pulse path. Never relax a hardware protection threshold or bypass an interlock to obtain a reading. If uncertainty is too large, select a better reference or revise the test.

## Provisional KiCad constraints

The project custom rules reserve 8 mm clearance and creepage between `SELV_CONTROL` and hazardous net classes. This is intentionally conservative for early placement but is **not derived from a complete insulation-coordination analysis**. It may be insufficient or unnecessarily large depending on the final working voltage, impulse level, material, altitude, and insulation category. The value must be replaced by reviewed calculations before layout release.

Power track-width defaults are routing aids only. Continuous current capacity must be calculated from copper weight, layer, allowable temperature rise, adjacent copper, vias, terminals, and cooling; high-current paths may require pours, parallel layers, wire, or busbars.

## Human review gates

The [development roadmap](ROADMAP.md) shows where each review fits in the project.

| Gate | Minimum evidence | Release allowed |
|---|---|---|
| G0 Requirements | Accepted rated input/output matrices and open-item owners | Architecture feasibility only |
| G1 Architecture | Accepted topology ADR, hazard analysis, quantitative interfaces | Detailed design |
| G2 Design | Independent schematic review, calculations, component derating, ERC evidence | PCB layout |
| G3 Layout | Insulation worksheet, creepage/clearance audit, current/thermal review, DRC evidence | Prototype fabrication |
| G4 First power | Current-limited isolated setup, barriers/PPE/procedure, discharge verification, emergency shutdown, reviewer sign-off | Controlled energization |
| G5 Validation | Protection, thermal, inrush, stability, EMC pre-scan, abnormal tests | Engineering validation |
| G6 Compliance | Accredited or qualified compliance evidence and production controls | Product release |

No AI agent may approve any gate.
