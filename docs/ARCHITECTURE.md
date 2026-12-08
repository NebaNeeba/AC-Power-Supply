# System architecture baseline

[Wiki 目錄](README.md) · [Requirements](PROJECT_REQUIREMENTS.md#product-requirements) · [Interface control](INTERFACE_CONTROL.md) · [Safety plan](SAFETY_AND_COMPLIANCE.md)

- Owner: Codex / system architecture
- Status: Proposed for feasibility work; not topology-frozen
- Related decision: [ADR-0001](decisions/0001-power-conversion-architecture.md)

## Candidate architecture

### Main power path

```mermaid
flowchart TD
    accTitle: Main AC power path
    accDescr: Power flows from the AC input through sheets 01 to 05. Sheet 03 provides the candidate isolation barrier. The isolated bus and the AC output remain hazardous.
    ACIn["AC input"] --> Input["01 Input protection, EMI filter and precharge"]
    Input --> PFC["02 PFC and hazardous DC link"]
    PFC --> Isolation["03 Isolated DC/DC"]
    Isolation -->|Hazardous isolated DC bus| Inverter["04 Full-bridge SPWM inverter and LC filter"]
    Inverter --> Relay["05 Output relay and protection"]
    Relay --> ACOut["AC output"]
```

Sheet 03 contains the proposed galvanic isolation barrier. Its required insulation class (basic or reinforced) is TBD. The isolated high-voltage bus and AC output remain hazardous. PFC, converter topology, semiconductor technology, switching frequency and output bonding remain open for feasibility review.

### Control and protection paths

Dashed arrows show measurement and command signals. Thick arrows show hardware paths that can disable inverter drive independently of the main firmware.

```mermaid
flowchart TD
    accTitle: Control and protection paths
    accDescr: Output sensing feeds sheet 06. Its comparators and the front-panel interlock can inhibit inverter drive independently of the main firmware.
    OutputSense["05 Output terminal sensing"] -.-> Measurement["06 Isolated measurement and protection comparators"]
    Measurement -.->|Measurement feedback| Control["07 SELV control and communications"]
    Panel["09 Front panel and interlock"] <-.->|Commands and status| Control
    Measurement ==>|Fast hardware trip| Drive["04 Inverter gate drive"]
    Panel ==>|Hardware interlock| Drive
    Control -.->|PWM via isolated drivers| Drive
    Control -.->|Safety supervisor relay command| OutputSwitch["05 Output switch"]
```

Sheet 08 provides auxiliary power for startup and isolated rails for the controller, sensing and gate drives. See the [electrical domains](INTERFACE_CONTROL.md#electrical-domains-and-naming) and [power-stage signals](INTERFACE_CONTROL.md#power-stage-control-interface-to-be-quantified) for the interfaces behind these diagrams.

## Partition responsibilities

Open the [KiCad project notes](../hardware/ac_power_supply/README.md) for the project entry point. The [electrical domains](INTERFACE_CONTROL.md#electrical-domains-and-naming) and [power-stage signals](INTERFACE_CONTROL.md#power-stage-control-interface-to-be-quantified) apply across these sheets.

| Sheet | Responsibility | Critical interfaces / review points |
|---|---|---|
| 01 Input protection & EMI | Connector, fuse/breaker, surge protection, EMI filter, input sensing, inrush/precharge | Input current at low line; PE/chassis; discharge; surge energy |
| 02 PFC & DC link | Rectification/PFC, bulk energy, bus sensing, bleeder/discharge | Bus voltage TBD; ride-through; touch-energy; PFC control |
| 03 Isolated DC/DC | Regulated isolated high-voltage bus and primary-secondary barrier | Insulation system; transformer; fault transfer; Y-cap leakage |
| 04 Inverter & output filter | SPWM bridge, gate drive, LC filter, damping | 50 A pulse SOA, filter resonance, continuous current at 90 Vrms, and 270 Vrms / 42 Hz corner |
| 05 Output protection | Output contactor/relay, fusing, discharge, terminal sensing | Safe-off; welded contact detection; terminal accessibility |
| 06 Measurement | Isolated V/I acquisition and fast hardware trip paths | Bandwidth; accuracy; isolation; saturation during inrush |
| 07 Control & communications | Real-time loops, supervisory state machine, SCPI-like API | Watchdog; fail-safe defaults; transport isolation |
| 08 Auxiliary power | Isolated rails for controller, sensing, gate drives, fans | Startup ordering; isolation ratings; hold-up and brownout |
| 09 Front panel & interlock | Local UI, E-stop/interlock, indicators, fan/thermal inputs | Hardware authority over firmware; accessible SELV only |

## Power topology trade study

The candidate architecture uses an isolated high-frequency DC/DC followed by an output inverter because it can provide input/output galvanic isolation without a 50/60 Hz 1 kVA transformer and can regulate multiple global output voltages. It carries substantial transformer, common-mode EMI, gate-drive, and fault-energy complexity.

The [ADR-0001 acceptance criteria](decisions/0001-power-conversion-architecture.md#acceptance-evidence) cover at least these options:

1. High-frequency isolated DC/DC + inverter (candidate baseline).
2. Non-isolated DC link + inverter + 50/60 Hz output isolation transformer.
3. Commercial isolated power module / programmable source module approach.

Compare safety isolation, 50 A pulse behavior, 90 Vrms continuous-current and thermal capability, and high-voltage/low-frequency feasibility at 270 Vrms / 42 Hz. Include transformer V/Hz for the line-frequency option, efficiency, acoustic noise, mass, BOM risk, control complexity, EMI, and testability.

## Architectural invariants

Trace the design to [protection and safety requirements](PROJECT_REQUIREMENTS.md#protection-and-safety) and the [safety review evidence](SAFETY_AND_COMPLIANCE.md#required-safety-artifacts-before-topology-freeze).

- Firmware is never the only overvoltage, overcurrent, or safe-off protection.
- An isolated, fast hardware trip path must remove inverter drive independently of the main application firmware.
- Output enable is fail-safe; reset, brownout, cable disconnect, and watchdog expiry command safe-off.
- PE/chassis is not a signal return. Output bonding/floating behavior is a reviewed product decision.
- No sheet may bridge hazardous and SELV domains with an unreviewed component, copper path, mounting feature, shield, heatsink, or test point.
- Pulse-current qualification includes semiconductors, magnetics, capacitors, shunts/sensors, relay contacts, connectors, copper, and protection timing—not just the inverter switch data-sheet peak current.

## Control states (minimum)

```mermaid
stateDiagram-v2
    accTitle: Minimum control states
    accDescr: The normal start-up sequence runs from OFF to OUTPUT_ON. A protection trip during operation or start-up causes a hardware action and a latched fault.
    state "Start-up and operation" as Startup
    state Startup {
        [*] --> OFF
        OFF --> SELF_TEST
        SELF_TEST --> STANDBY
        STANDBY --> PRECHARGE
        PRECHARGE --> READY
        READY --> OUTPUT_ON: Explicit enable and checks satisfied
    }
    Startup --> FAULT_LATCHED: Protection trip
```

Transitions into `OUTPUT_ON` require satisfied interlocks, valid calibration/configuration, stable buses, and an explicit local or remote enable. Any protection trip goes through a deterministic hardware action and a recorded supervisory state transition.
