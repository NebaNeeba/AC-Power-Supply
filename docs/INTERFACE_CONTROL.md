# Interface control baseline

[Wiki 目錄](README.md) · [Sheet responsibilities](ARCHITECTURE.md#partition-responsibilities) · [Control and measurement requirements](PROJECT_REQUIREMENTS.md#control-and-measurement)

Status: Draft. This document defines boundaries that detailed KiCad work must not change without architecture review.

## Electrical domains and naming

| Domain | Net prefix | Meaning |
|---|---|---|
| Hazardous input/primary | `PRI_` | Utility-referenced input, rectifier, PFC primary circuitry |
| Hazardous DC link | `BUS_` | High-energy primary DC bus |
| Isolated high-voltage power | `ISOHV_` | Secondary high-voltage bus feeding the inverter |
| AC output | `OUT_` | Programmable output and output sensing ahead of isolation interfaces |
| SELV control | `SELV_` | User-accessible/control-side low voltage |
| Protective earth/chassis | `PE_` | Safety earth and chassis bonding; never a functional return by assumption |

## Cross-domain interface rules

See the [safety evidence for isolation, grounding and terminals](SAFETY_AND_COMPLIANCE.md#required-safety-artifacts-before-topology-freeze).

- Every crossing has a named isolation component and specified working/withstand voltage, insulation type, creepage, clearance, surge behavior, common-mode transient immunity, and failure response.
- Control commands across an isolation barrier are paired with an independent hardware disable/trip path.
- Analog measurement crossings declare full-scale range, bandwidth, accuracy budget, latency, saturation recovery, and behavior during the 50 A pulse.
- Connectors declare mating system, pin assignment, voltage/current rating, touch protection, keying, PE-first/last requirements, and fault-current capability.

## Programmable command model (candidate)

The application layer is SCPI-like and independent of transport. Minimum semantic operations:

```text
SOUR:VOLT <Vrms>
SOUR:FREQ <Hz>
OUTP ON|OFF
MEAS:VOLT?
MEAS:CURR?
MEAS:POW?
SYST:ERR?
STAT:OPER?
*IDN?
*RST
```

Commands are illustrative until the firmware/API ADR is accepted. `*RST` must result in output disabled. Communications failure must not leave an uncontrolled enabled output.

`SOUR:VOLT` and `SOUR:FREQ` set independent targets within [`OUT-003` and `OUT-004`](PROJECT_REQUIREMENTS.md#output-and-power) (90–270 Vrms and 42–65 Hz). Use `OUTP OFF` for the disabled state. Setpoint increments and accuracy remain open.

## Power-stage control interface (to be quantified)

| Signal group | Producer -> consumer | Required behavior |
|---|---|---|
| PWM commands | Real-time controller -> isolated gate drivers | Disabled by default; hardware-gated by trip/interlock |
| Fast trip | Comparators/protection -> gate-drive enable | Independent of application firmware; deterministic latency TBD |
| Bus measurements | Power domains -> controller | Isolated; valid-range diagnostics; overrange defined |
| Output measurements | Output domain -> controller | Isolation and bandwidth support regulation plus inrush capture |
| Relay/contactor command | Safety supervisor -> output switch | Force-open on reset/brownout; welded-contact feedback |
| Thermal/fan | Sensors/tach -> safety supervisor | Open/short diagnostics; reviewed derating/trip thresholds |

Detailed implementation [work packages](../work-packages/TEMPLATE.md) must fill quantitative contracts before selecting parts. See the [control states](ARCHITECTURE.md#control-states-minimum) for power-up and fault behavior.
