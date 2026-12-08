# Tooling and third-party resource register

[Wiki 目錄](README.md) · [Development environment](DEVELOPMENT_ENVIRONMENT.md) · [Third-party resource policy](../AGENTS.md#third-party-resource-policy)

- Owner: Codex
- Last researched: 2026-12-08
- Policy status: Draft

This register separates helpful tools from required dependencies. Installing a KiCad PCM package can execute third-party code; the KiCad documentation explicitly states that PCM packages are not developed or guaranteed by the KiCad developers. Review source, version, license, and release notes before installation: https://docs.kicad.org/10.0/en/kicad/kicad.html#_plugin_and_content_manager

## Recommendation summary

### Use now — no extra installation

| Resource | Decision | Why / constraint |
|---|---|---|
| KiCad 10 standard symbols, footprints, and 3D models | Use | Reproducible baseline; official libraries are CC-BY-SA 4.0 with a design-use exception. Verify every production footprint against the manufacturer drawing. https://www.kicad.org/libraries/license/ |
| `kicad-cli` ERC/DRC | Use | Native, scriptable checks with no Python plugin API dependency. Current project verification uses it. https://docs.kicad.org/10.0/en/cli/cli.html |
| KiCad custom DRC rules | Use provisionally | KiCad 10 supports `clearance` and `creepage` constraints. Values still require a safety calculation. https://docs.kicad.org/10.0/en/pcbnew/pcbnew.html#custom_design_rules |
| KiCad jobsets | Evaluate when exports begin | Native repeatable ERC/DRC/export pipeline stored as `.kicad_jobset`; avoid inventing a separate release pipeline too early. https://docs.kicad.org/10.0/en/kicad/kicad.html#jobsets |
| KiCad/ngspice simulator | Use for early ideal/control studies | Built in, useful for transient/AC/FFT. Manufacturer models need pin/model validation and may use unsupported simulator extensions. https://docs.kicad.org/10.0/en/eeschema/eeschema.html#simulator |
| KiCad PCB Calculator | Use as a cross-check | Use for preliminary track-width and spacing estimates. Validate output current at the 90 Vrms corner and the 50 A pulse path separately. https://docs.kicad.org/10.0/en/pcb_calculator/pcb_calculator.html |

### Evaluate later — install only with a concrete work package

| Resource | Candidate version/status | Recommended trigger | Risks / validation |
|---|---|---|---|
| InteractiveHtmlBom | v2.12.0 current in the researched release stream; v2.11.x added/fixed KiCad 10 support | Assembly/debug documentation once footprints and variants exist | Pin exact release; test on KiCad 10 patch version; output is a snapshot that must match final board revision. https://github.com/openscopeproject/InteractiveHtmlBom/releases |
| KiKit | v1.8.1; v1.8 introduced KiCad 10 support and v1.8.1 fixed 10.0.5 issues | Panelization, stencil, or repeatable fabrication packaging | PCM front end plus separately installed Python backend increases environment complexity. Do not add before panel/manufacturing needs exist. https://github.com/yaqwsx/KiKit/releases |
| KiBot | v1.9.1 in researched release stream; KiCad 10 support exists but some native-variant/render paths remain limited | CI needs exceed native jobsets, such as complex reports/variants/fab bundles | Large dependency surface and Python/API compatibility. Compare against native jobsets first. https://github.com/INTI-CMNB/KiBot/releases |
| FreeCAD + KiCad StepUp | External workbench | Enclosure, heatsink, airflow/mechanical clearances, connector fit, and reliable STEP round trips | Pin FreeCAD/StepUp versions; verify imported board outline and every critical 3D origin/orientation. https://www.kicad.org/external-tools/stepup/ |
| Manufacturer SPICE models | Per selected component and data-sheet revision | Topology/component feasibility and switching/control verification | Check license, simulator compatibility, pin order, model limits, convergence, temperature coverage, and correlate with data sheet/bench. |
| Vendor power-design/simulation tools | Per chosen semiconductor/controller vendor | After topology and vendor shortlist | Results are not interchangeable across vendors; export assumptions/calculations into repo rather than depending on an online project alone. |

### Avoid as a project dependency for now

- Bulk symbol/footprint/model downloads with unknown revision or license.
- A private global KiCad library not committed via `${KIPRJMOD}`.
- Auto-generated or AI-generated production footprints without independent drawing comparison.
- Nightly KiCad or plugin builds for normal project work.
- Direct schematic/PCB file generation by ad-hoc scripts as a substitute for reviewed design capture. Scripts may generate test fixtures or perform read-only checks when their format and output are validated.
- Installing every promising PCM plugin. Each plugin expands executable supply-chain and cross-device reproducibility risk.

## Third-party CAD intake checklist

Record this information next to each imported resource and cite it in the relevant [work package](../work-packages/TEMPLATE.md):

| Field | Required evidence |
|---|---|
| Identity | Manufacturer, exact MPN, package code, data-sheet URL/revision |
| Source | Direct download URL/repository and retrieval date |
| Version | Release/tag/commit or file hash |
| License | Redistribution and project-use permission |
| Symbol | Pin numbers/names/types, hidden power pins, units, no-connects |
| Footprint | Pad numbers/sizes, hole/slot plating and tolerances, courtyard, polarity/pin-1, creepage features |
| 3D model | Body dimensions, origin, rotation, height, connector mating envelope |
| Electrical model | Pin order, supported simulator, temperature/range limits, convergence settings |
| Review | Reviewer, date, manufacturer drawing comparison, test component/board if needed |

## Installation log

No third-party KiCad extension was installed as part of the initial project skeleton. This is deliberate: current work is requirements and architecture, and KiCad 10 already provides the necessary schematic/PCB, custom-rule, CLI, jobset, calculator, and ngspice foundations.
