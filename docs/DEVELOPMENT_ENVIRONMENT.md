# Development environment and cross-device setup

[Wiki 目錄](README.md) · [KiCad project notes](../hardware/ac_power_supply/README.md) · [Tooling and libraries](TOOLING_AND_LIBRARIES.md)

- Environment baseline: v0.1
- Last verified locally: 2026-12-08
- Local KiCad found: 10.0.7 on Windows

## Required tools

| Tool | Required baseline | Purpose |
|---|---|---|
| KiCad | 10.x, same major version on all devices | Schematic, PCB, ERC/DRC, fabrication exports |
| Git | Current supported release | Version control and cross-device sync |
| PowerShell | 7 recommended; Windows PowerShell 5.1 should work | Local verification script |
| Codex | Project repository access | System architecture, requirements, reviews, work packages, tooling research |
| Claude Code | Project repository access | Approved detailed implementation work packages |
| Notion | Personal account, project page linked from this repo | Browseable knowledge, tasks, decisions, and AI handoffs |

KiCad's current public system guidance recommends 64-bit hardware, more than 2 GB RAM, up to 10 GB disk, 1920x1080 or higher display, and OpenGL 2.1-capable graphics. Project work will normally benefit from substantially more RAM and screen space. Reference: https://www.kicad.org/help/system-requirements/

## Windows setup

1. Install the latest KiCad 10.x patch release and standard symbol/footprint/3D libraries.
2. Confirm CLI availability:

   ```powershell
   & 'C:\Program Files\KiCad\10.0\bin\kicad-cli.exe' version
   ```

3. Clone the repository to a local path without cloud-sync file locking.
4. Open the [KiCad project file](../hardware/ac_power_supply/ac_power_supply.kicad_pro) once so KiCad can initialize user-local settings.
5. Run [`./scripts/verify-kicad.ps1`](../scripts/verify-kicad.ps1) from the repository root.

## macOS/Linux setup

Install KiCad 10.x including standard libraries, ensure `kicad-cli` is on `PATH`, then run the equivalent CLI ERC/DRC commands in the [verification script](../scripts/verify-kicad.ps1). A portable shell script can be added when a non-Windows development device is confirmed.

## Version-control policy

- Commit `.kicad_pro`, `.kicad_sch`, `.kicad_pcb`, `.kicad_dru`, project library tables, source footprints/symbols, scripts, and design documents.
- Do not commit local `.kicad_prl`, autosaves, backup folders, generated reports, plots, Gerbers, drill files, or STEP exports unless a release process explicitly stages them.
- Use one logical design change per commit. Include requirement/work-package IDs in the message when applicable.
- Before switching devices: save all KiCad editors, run verification, inspect `git status`, commit, and push. On the next device, pull before opening KiCad.
- Avoid editing the same KiCad sheet on two devices or branches simultaneously; text merges of S-expression CAD files require visual verification.

## GitHub / Notion boundary

- [The wiki index](README.md) is the repository entry point for document navigation and cross-references.
- GitHub/repository is authoritative for versioned requirements, ADRs, KiCad sources, scripts, and work packages.
- The Notion page [AC Power Supply｜個人專案知識庫（非公司專案）](https://app.notion.com/p/43034fb1d7ac81e08bfbf296acd6dcb8) is the browseable task/decision/handoff index in the user's personal account. The label distinguishes this personal effort from work projects; it is not a workspace security boundary.
- When Notion and Git conflict, keep the repository version, open a synchronization task, and update the Notion summary. Do not silently resolve the difference in Notion.

## Library policy

- Start with KiCad 10 standard libraries.
- Pin every production component to manufacturer part number, data-sheet revision, voltage/current/temperature ratings, lifecycle status, and verified footprint.
- Put project-specific symbols/footprints under `hardware/ac_power_supply/lib/` when introduced and use project-relative `${KIPRJMOD}` paths.
- Never rely on a private global library for a committed design.
- Supplier/third-party libraries require license review and a visual/3D/pad-number verification before use.

## Environment upgrade procedure

Do not casually save with a newer KiCad major version. Propose an ADR, create a branch, back up the project, perform the upgrade, run ERC/DRC and visual diff review, and confirm that every collaborator can use the new baseline before merging.
