# Development roadmap

[Wiki 目錄](README.md) · [Open requirements](PROJECT_REQUIREMENTS.md#open-decisions-required-before-topology-freeze) · [Review gates](SAFETY_AND_COMPLIANCE.md#human-review-gates)

## Phase 0 — Requirements and feasibility (current)

- Close the [rated input matrix](PROJECT_REQUIREMENTS.md#mains-input) and [output performance targets](PROJECT_REQUIREMENTS.md#output-and-power).
- Define the 50 A / 300 us pulse fixture, phase angle, repetition, sag, and pass/fail behavior in the [inrush requirements](PROJECT_REQUIREMENTS.md#inrush).
- Complete the [topology trade study](ARCHITECTURE.md#power-topology-trade-study) and [preliminary hazard analysis](SAFETY_AND_COMPLIANCE.md#required-safety-artifacts-before-topology-freeze).
- Select applicable standards with a qualified reviewer.
- Build low-energy simulations and control-loop models.

Exit requires G0 and G1 evidence and acceptance of [ADR-0001](decisions/0001-power-conversion-architecture.md).

## Phase 1 — Low-energy proof of concept

- Prove modulation, sensing, fast trip, output filter damping, and SCPI-like state model at safe extra-low energy/voltage.
- Correlate simulation and bench results.
- Define [DUT calibration](PROJECT_REQUIREMENTS.md#dut-calibration-and-reference-instruments) and fault logging.

Exit: stable closed-loop behavior and deterministic protection at reduced energy.

## Phase 2 — Power-stage engineering prototypes

- Implement input/PFC, isolation stage, inverter, auxiliary power, and protection as reviewable modules.
- Use staged DC/current-limited testing before mains operation.
- Validate SOA, magnetics, thermal design, isolation components, and abnormal conditions.

Exit: G2/G3 reviews and controlled G4 first-power authorization.

## Phase 3 — Integrated EVT

- Rated-input/output matrix, all four voltage/frequency endpoint combinations, the 90 Vrms continuous-current thermal point, nonlinear LED loads, and 50 A pulse qualification at 230 Vrms.
- Protection fault matrix, long-duration/derating, leakage/discharge, acoustic and EMI pre-scan.
- Mechanical enclosure, airflow, connectors, interlocks, labeling.

Exit: G5 evidence and resolved critical defects.

## Phase 4 — Compliance and release

- Compliance test plan and regional variants.
- Accredited/qualified safety and EMC testing.
- Production test, calibration, traceability, firmware release/update process.

Exit: G6 human approval only.
