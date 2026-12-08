# KiCad project notes

[Wiki 目錄](../../docs/README.md) · [Development setup](../../docs/DEVELOPMENT_ENVIRONMENT.md#required-tools) · [Safety plan](../../docs/SAFETY_AND_COMPLIANCE.md)

Open [`ac_power_supply.kicad_pro`](ac_power_supply.kicad_pro) with KiCad 10.x.

## Current contents

- Top-level A3 system architecture schematic plus nine linked A4 responsibility sheets.
- Provisional four-layer, 300 mm × 220 mm placeholder board. Both the stackup and outline are intentionally unfrozen.
- Net classes for `PRI_*`, `BUS_*`, `ISOHV_*`, `OUT_*`, `SELV_*`, and `PE_*` domains.
- Provisional 8 mm hazardous-to-SELV clearance and creepage custom rules.

## Important limitations

There is no detailed circuit, placement, routing, component rating, thermal result, insulation-coordination result, or manufacturing release in this project yet. Passing ERC/DRC only confirms that the current skeleton and configured rules parse cleanly.

Before editing a child sheet, read its [scope and review points](../../docs/ARCHITECTURE.md#partition-responsibilities), the [interface contracts](../../docs/INTERFACE_CONTROL.md) and the approved work package. Architecture-impacting changes return to Codex/system review.

Run the [ERC/DRC verification script](../../scripts/verify-kicad.ps1) from the repository root:

```powershell
./scripts/verify-kicad.ps1
```
