# ADR-0001: Power-conversion architecture

[Wiki 目錄](../README.md) · [ADR 索引](README.md) · [拓撲比較](../ARCHITECTURE.md#power-topology-trade-study)

- Status: Proposed
- Date: 2026-12-08
- Owner: Codex / system architecture

## Context

The design targets are an independently programmable 90–270 Vrms, 42–65 Hz single-phase output, up to a provisional 1 kVA, and tolerance of a 50 A / 300 us LED-driver inrush event at 230 Vrms. Input rating, output accuracy and quality, the continuous load envelope, isolation category, size, mass, cost, and acoustics remain open. The regional supply references and endpoint rationale are in [the requirements baseline](../PROJECT_REQUIREMENTS.md#regional-supply-references-for-out-003-and-out-004).

The first use case is calibration of DUT power readings with a MEAN WELL XLG-75-L-AB as a representative load. A suitable external meter provides the reference. Establish the measurement workflow and capture representative cold starts with a commercial programmable AC source and a reviewed fixture before committing to a custom power stage. Set the source's accuracy and stability targets from the DUT test needs while preserving the safety requirements.

## Proposed decision

Use the following as the feasibility baseline:

`AC input -> protection/EMI/precharge -> PFC/DC link -> isolated regulated DC/DC -> full-bridge SPWM inverter -> LC filter -> output disconnect/protection`

Keep the real-time controller and user interfaces in a SELV domain. Provide independent hardware trips and fail-safe gate/output disable paths.

## Why not yet accepted

The baseline has not been compared quantitatively with a line-frequency isolation-transformer or commercial module approach. It also needs an accepted input rating and output load envelope, insulation coordination, semiconductor/magnetics feasibility, common-mode EMI analysis, and 50 A pulse SOA evidence.

## Acceptance evidence

- Mains input [`IN-001/002`](../PROJECT_REQUIREMENTS.md#mains-input), output [`OUT-003` through `OUT-005`](../PROJECT_REQUIREMENTS.md#output-and-power), inrush [`INR-002`](../PROJECT_REQUIREMENTS.md#inrush), and environment constraints closed.
- Reference measurement boundary, instrument ranges, and fixture safety reviewed against [`MEAS-002`](../PROJECT_REQUIREMENTS.md#control-and-measurement) and [`SAFE-004`](../PROJECT_REQUIREMENTS.md#protection-and-safety).
- Three-option trade study covering safety, pulse/continuous stress, efficiency, mass, cost, EMI, control complexity, and testability.
- Preliminary loss/thermal estimates at low-line input, the 90 Vrms continuous-current corner, 230 V full load, and pulse load. Check regulation headroom and magnetic flux at 270 Vrms / 42 Hz.
- Preliminary insulation, protection, and fault-energy concept reviewed by a qualified human under the [architecture review gate](../SAFETY_AND_COMPLIANCE.md#human-review-gates).

## Consequences if accepted

The [KiCad hierarchy](../ARCHITECTURE.md#partition-responsibilities) becomes the mandatory partition. Detailed work may refine circuits inside sheets but must not remove the isolation or independent protection boundaries without a replacement ADR.
