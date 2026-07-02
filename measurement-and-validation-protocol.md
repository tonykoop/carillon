<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# Measurement And Validation Protocol

Status: L2 (deepened, not promoted) planning protocol. No measurement in this document is
fabrication authority until a value is recorded with source, instrument, method,
date, reviewer, and uncertainty.

## Authority Promotion Rules

Every physical field starts as `pending_measurement`. Promotion to fabrication
authority requires:

- A named artifact: action mule, measured bell, foundry drawing, tower drawing,
  reviewed CAD model, or structural engineering note.
- A measuring method: tool, setup, operator, environmental notes, and repeat
  count.
- A review owner: bell founder/tuner, carillon technician, structural engineer,
  or action builder as appropriate.
- A traceable register update in `visual-output-register.csv` or its successor.

## Bell System Measurements

| field | current authority | measurement needed before fabrication authority |
| --- | --- | --- |
| bell count and compass | pending_measurement | selected reference instrument or explicit commissioned scope, reviewed by carillon specialist |
| bell profile family | pending_measurement | foundry or measured exemplar profile record, not generated geometry |
| bell alloy and heat history | pending_measurement | foundry specification or metallurgical review |
| bell mass and lifting points | pending_measurement | foundry or measured bell record plus rigging review |
| partial frequencies and decay | pending_measurement | tuner measurement log per bell with environmental notes |
| strike point | pending_measurement | specialist mark or measured strike test, tied to the actual bell |

## Keyboard And Action Measurements

| field | current authority | measurement needed before fabrication authority |
| --- | --- | --- |
| baton travel | pending_measurement | action mule travel log with unloaded and loaded trials |
| pedal travel | pending_measurement | pedal mule log with force and return observations |
| dynamic control range | pending_measurement | repeated soft/medium/strong strikes on a test load, no musical claim |
| lost motion | pending_measurement | measured slack at baton, adjuster, and clapper-side endpoints |
| rebound and reset | pending_measurement | high-speed or repeated observation that clapper clears and returns |
| regulation access | pending_measurement | maintenance trial showing adjustment without dismantling hidden assemblies |

## Transmission Measurements

| field | current authority | measurement needed before fabrication authority |
| --- | --- | --- |
| wire or tracker route | pending_measurement | tower/frame path survey and service-access review |
| guide spacing | pending_measurement | prototype routing test for friction, rattle, and binding |
| adjuster range | pending_measurement | action mule adjustment log, not inferred from layout |
| return spring behavior | pending_measurement | repeated return test under expected routing conditions |
| environmental drift | pending_measurement | humidity/temperature observation plan before fixed installation |

## Tower Or Frame Measurements

| field | current authority | measurement needed before fabrication authority |
| --- | --- | --- |
| support loads | pending_measurement | structural engineering calculation based on real bell/foundry records |
| dynamic strike loads | pending_measurement | engineering review using measured or specified clapper/bell system |
| maintenance access | pending_measurement | reviewed access route with fall, weather, and service constraints |
| weather exposure | pending_measurement | installation-specific materials and corrosion review |

## Validation Sequence

1. Build a non-sounding action mule with a surrogate load.
2. Measure baton/pedal travel, force feel, lost motion, reset, rattle, and access.
3. Review transmission routing on a representative frame before any bell claims.
4. Select or measure real bells only after action behavior is understood.
5. Promote individual fields from `pending_measurement` only after documented
   review; do not promote whole subsystems by assumption.
