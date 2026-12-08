# Codex and Claude Code collaboration model

[Wiki 目錄](README.md) · [Agent instructions](../AGENTS.md) · [Claude Code instructions](../CLAUDE.md) · [Work-package template](../work-packages/TEMPLATE.md)

## Default responsibility split

| Activity | Codex | Claude Code | Human owner/reviewer |
|---|---|---|---|
| Product requirements and traceability | Responsible | Consulted | Approves priorities/ratings |
| Power architecture and topology trade study | Responsible | Provides feasibility evidence | Approves topology and safety gates |
| Interface contracts and sheet partitioning | Responsible | Reviews implementability | Resolves product choices |
| Tool, extension, library, simulation, and automation research | Responsible; records license/provenance/version risk | Uses only approved set | Approves material toolchain additions |
| Work-package definition/acceptance | Responsible | Executes and reports | Reviews safety-critical acceptance |
| Detailed schematic capture and component research | Reviews | Responsible when assigned | Approves safety-critical selections |
| PCB placement/routing and library creation | Reviews constraints/results | Responsible when assigned | Approves release |
| ERC/DRC/test automation | Defines required evidence | Runs/implements | Reviews exceptions |
| Fabrication/energization decision | No authority | No authority | Sole authority |

## Information exchange

- **Repository/GitHub:** the [wiki index](README.md) links to the authoritative, versioned design artifacts, requirements, ADRs, interfaces, work packages, KiCad, scripts, and evidence.
- **Notion:** personal-project knowledge home, task/decision index, readable summaries, and Codex/Claude handoffs. It is labelled as a personal project to distinguish it from work projects.
- **Chat:** working discussion only. Durable decisions move to an ADR/repo document and receive a Notion index update.

If Notion and Git conflict, the accepted repository document wins. Create a visible synchronization task; never treat the most recently edited copy as automatically correct.

## Workflow

1. Codex updates the [requirements](PROJECT_REQUIREMENTS.md), [ADRs](decisions/README.md), [interfaces](INTERFACE_CONTROL.md), hazards, tooling decisions, and verification criteria.
2. Codex issues a small `WP-xxxx` using the [work-package template](../work-packages/TEMPLATE.md).
3. Claude Code performs only that package and returns evidence and deviations.
4. Codex checks traceability, architecture consistency, safety impact, objective acceptance criteria, and updates the repo/Notion indexes.
5. A qualified human approves any [design or safety gate](SAFETY_AND_COMPLIANCE.md#human-review-gates).

## Definition of a good work package

- One bounded outcome, normally one KiCad sheet or one interface.
- Explicit requirement IDs and accepted ADRs.
- Allowed and forbidden files.
- Quantitative electrical interfaces and safety constraints.
- Required calculations, data sheets, ERC/DRC commands, and visual checks.
- Approved tools/library revisions and a list of decisions Claude Code must return instead of guessing.

## Handoff format from Claude Code

```text
Work package:
Outcome:
Changed files:
Requirements covered:
Calculations/data sheets:
Checks and exact results:
Assumptions:
Open issues / proposed architecture changes:
Safety statement: not approved for fabrication or energization
```

## Review principle

Codex should reject work that is locally plausible but changes a system boundary, hides a TBD, lacks pulse/thermal/voltage derating evidence, adds an unapproved dependency, or treats a CAD rule as safety proof. Claude Code should stop and ask when a work package requires such a decision.
