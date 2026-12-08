# Claude Code working agreement

[Wiki 目錄](docs/README.md) · [Collaboration workflow](docs/AI_COLLABORATION.md#workflow)

Read [AGENTS.md](AGENTS.md) first. Your default role in this repository is detailed implementation from an approved file based on the [work-package template](work-packages/TEMPLATE.md).

Before editing:

1. Identify the active work-package ID and its allowed files/sheets.
2. Check all referenced [requirement](docs/PROJECT_REQUIREMENTS.md#product-requirements) and [interface](docs/INTERFACE_CONTROL.md) IDs.
3. Report any contradiction, missing safety-critical value, or architecture choice that the package leaves ambiguous.

During implementation, do not alter requirement targets, ADR status, system partitioning, isolation boundaries, protection philosophy, shared interface contracts, or the approved tool/library set to make the local design easier. Propose such changes back to Codex as a documented issue.

Handoff must include changed files, ERC/DRC or other test results, requirement coverage, assumptions used, and all remaining warnings/TBDs. A passing tool check does not authorize fabrication or energization.
