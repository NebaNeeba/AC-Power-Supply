# WP-XXXX: Short outcome

[Wiki 目錄](../docs/README.md) · [Collaboration workflow](../docs/AI_COLLABORATION.md#workflow) · [Review gates](../docs/SAFETY_AND_COMPLIANCE.md#human-review-gates)

- Status: Draft / Approved / In progress / Review / Accepted
- Issuer: Codex
- Implementer: Claude Code
- Requirements: record IDs and link to their sections in the [requirements baseline](../docs/PROJECT_REQUIREMENTS.md#product-requirements).
- Decisions and interfaces: link to the applicable [ADR](../docs/decisions/README.md) and [interface sections](../docs/INTERFACE_CONTROL.md).
- Approved tools/libraries: exact names and revisions

## Outcome

One sentence describing the bounded delivered result.

## Inputs and fixed decisions

- Quantitative input/output interface values.
- Already accepted topology and component constraints.
- Referenced data sheets and calculations.

## Allowed scope

- Files/sheets that may be changed.
- New files that may be added.

## Forbidden / escalate instead of guessing

- Architecture, isolation, safety, protection, shared-interface, or toolchain decisions outside the package.
- Any unresolved numeric value that affects rating, SOA, creepage/clearance, thermal behavior, or protection.

## Deliverables

- KiCad/code/document artifacts.
- Calculations and source references.
- Traceability and Notion handoff updates.

## Acceptance checks

```powershell
./scripts/verify-kicad.ps1
```

- Add package-specific electrical, simulation, visual, and fault checks.
- State exact pass/fail limits; “looks reasonable” is not acceptance.

## Handoff

Use the [Claude Code handoff format](../docs/AI_COLLABORATION.md#handoff-format-from-claude-code). Never claim fabrication or energization approval.
