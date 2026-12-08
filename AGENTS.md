# Project instructions for AI coding agents

[Wiki 目錄](docs/README.md) · [Collaboration workflow](docs/AI_COLLABORATION.md)

This repository develops a mains-connected 1 kVA programmable AC source. Treat every power-stage artifact as safety-critical. AI output is never approval to fabricate, energize, or certify hardware.

## Sources of truth

Use this precedence order:

1. [Product requirements](docs/PROJECT_REQUIREMENTS.md#product-requirements), including IDs and status.
2. Accepted records in the [ADR index](docs/decisions/README.md).
3. [Interface contracts](docs/INTERFACE_CONTROL.md).
4. The active approved `work-packages/WP-xxxx.md`.
5. KiCad implementation and supporting code.

If lower-level work conflicts with a higher-level source, stop the conflicting work and report it. Do not silently rewrite requirements to fit an implementation.

## Agent roles

- **Codex is the system architect by default.** It owns requirement quality, system partitioning, interface contracts, safety review gates, traceability, verification strategy, and approval/rejection of work packages. It also researches and recommends development tools, KiCad extensions, libraries, simulation/automation tools, and third-party resources, including version, license, provenance, and supply-chain review.
- **Claude Code is the detail implementer by default.** It implements only an approved work package, stays within its assigned KiCad sheets/files, runs the specified checks, and returns evidence plus unresolved issues.
- A direct user instruction can change these defaults for a particular task. Record any architectural consequence before implementation.

Neither agent may self-approve a safety gate. Human review is required before prototype release and before first energization.

## Owner guidance and safety priority

- Assume the project owner is new to electrical equipment design. Explain unfamiliar terms on first use and state what a proposed decision changes for the user.
- Treat operator safety and fault containment as binding requirements. If measurement uncertainty or source accuracy conflicts with a safeguard, revise the measurement plan or use a suitable external instrument.
- For safety-critical decisions, gather applicable standards, manufacturer manuals or application notes, and independent engineering studies or documented test experience when available. Identify the exact model and conditions. Label manufacturer claims, engineering assumptions, and measured results separately.
- Start with simulations, de-energized reviews, and low-energy exercises. The project owner needs qualified hands-on supervision for energized mains or hazardous DC work. Escalate the work to a qualified power-electronics engineer or lab when that supervision or a rated setup is unavailable.

## Change control

- Use stable IDs such as `SYS-001`, `OUT-001`, `SAFE-001`, and `IF-001` in requirements and work packages.
- Keep the [Wiki index and cross-references](docs/README.md#文件維護) current when adding, renaming, or moving Markdown pages or sections.
- Architecture-impacting changes require an ADR in `docs/decisions/` with status `Proposed` or `Accepted`.
- Mark uncertain values `TBD` with an owner and closure evidence. Do not convert assumptions into requirements without review.
- Do not remove the `DO NOT FABRICATE` state until all release criteria in `docs/SAFETY_AND_COMPLIANCE.md` are satisfied and signed off by a qualified human reviewer.

## KiCad conventions

- Target KiCad 10.x; do not save with a newer major version without an accepted environment change.
- Keep the top-level sheet architectural. Detailed circuitry belongs in the assigned hierarchical sheet.
- Net names use domain prefixes: `PRI_`, `BUS_`, `ISOHV_`, `OUT_`, `SELV_`, `PE_`.
- Preserve `ac_power_supply.kicad_dru`; its values are provisional design constraints, not certification evidence.
- Do not commit `*.kicad_prl`, backups, generated reports, or manufacturing outputs.
- Run `./scripts/verify-kicad.ps1` before handing work back. A clean ERC/DRC is necessary but not sufficient.

## Third-party resource policy

- Codex recommends; the project owner approves material toolchain additions; Claude Code consumes only approved resources.
- Record source URL, exact version/revision, license, update policy, and validation evidence in the [tooling and resource register](docs/TOOLING_AND_LIBRARIES.md).
- Mirror project-critical symbols/footprints/models into the repository only when licensing permits, using `${KIPRJMOD}` paths.
- Visually and electrically verify pin mapping, pad numbering, courtyard, hole sizes, and 3D alignment. Never trust a downloaded CAD model solely because it imports cleanly.

## Safety review triggers

Escalate to Codex/system review before changing isolation topology, protective earth, fuse/breaker strategy, output disconnect method, DC-link voltage, current-sense isolation, creepage/clearance classes, power connector ratings, or protection behavior. Never infer creepage, clearance, insulation system, or component working voltage from nominal mains voltage alone.
