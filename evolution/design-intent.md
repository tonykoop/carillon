# Design Intent — carillon rev A

- Master CAD: none. This packet has no `cad/*.scad` (see `evolution/master/manifest.json` notes) —
  design.md and parametric-design-table.md withhold all bell/transmission/tower dimensions pending
  foundry/tuner and structural-engineering review.
- Function: A keyboard-played set of tuned cast-bronze bells. Baton/pedal action travels through a
  mechanical transmission (wires, trackers, guides, adjusters) to external clappers that strike
  fixed bells (design.md "Concept" / "Keyboard And Transmission" / "Clapper Mechanics").
- Environment: tower or engineered frame; bells and structure are exposed to weather and dynamic
  strike loads; service access for tine/clapper maintenance is required.
- Target qty: 1 (prototype action mule). Deadline: TBD. Budget/unit ceiling: TBD.

## Critical dimensions (carry tolerances)

| Feature | Nominal | Tolerance | Why critical | Source |
| --- | --- | --- | --- | --- |
| Bell count/compass/profile | TBD — pending_measurement | foundry/tuner review gate | pitch, tone, casting | design.md "Bell System"; bom.csv CAR-BOM-011 |
| Baton/pedal travel and leverage | TBD — pending_measurement | action-mule gate | playability, dynamics | parametric-design-table.md P-001, P-003 |
| Lost-motion / clapper clearance | TBD — pending_measurement | action-mule gate | no clapper resting on bell | parametric-design-table.md P-002, P-006 |
| Frame/tower load case | TBD — pending_measurement | structural-engineering gate | safety, service access | parametric-design-table.md P-007; bom.csv CAR-BOM-012 |
| Bell/tuning partials | TBD — pending_measurement | foundry/tuner review gate | musical tuning | parametric-design-table.md P-009, P-010 |

## Incidental (free for DFM)

- Console/keyboard cosmetic styling once action-mule ergonomics are fixed.
- Maintenance-access labeling and cosmetic guard styling.

## Must-nots (DFM may never violate)

- Never publish a bell profile, tuning table, or CAD/DXF until foundry/tuner and structural review
  gates in design.md "L2 Action-Mule Plan" are measured and reviewed (risk-FMEA.md FMEA-007, FMEA-011).
- Never assign tower/frame loads or lifting plans before structural engineering signoff
  (risk-FMEA.md FMEA-008; bom.csv CAR-BOM-012).
- Never treat estimate placeholders in bom.csv/cut-list.csv/parametric-design-table.md as
  fabrication dimensions.

## Material intent

- Bells: cast bronze, alloy/heat-history TBD pending foundry spec (bom.csv CAR-BOM-001).
- Transmission: wires/trackers/guides, material TBD (bom.csv CAR-BOM-004).
- Frame/tower: structural material TBD pending engineering review (bom.csv CAR-BOM-007).

## Stage status

Stage 0 intake complete 2026-07-01, concept-level only (no CAD master to intake). Gate A (Alpha
shop compile) cannot run without a CAD master and has NOT been started.
