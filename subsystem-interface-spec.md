<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# Subsystem Interface Spec

Status: L2 (deepened, not promoted) interface specification. All interface values are symbolic
or `pending_measurement`.

## Interface Map

| interface | upstream subsystem | downstream subsystem | exchanged behavior | authority |
| --- | --- | --- | --- | --- |
| I-KEY-TRAN | baton/pedal keyboard | transmission | player travel and force become guided pull motion | pending_measurement |
| I-TRAN-ADJ | transmission | adjusters | routing slack becomes regulatable lost motion | pending_measurement |
| I-ADJ-CLAP | adjusters | clapper assembly | regulated motion becomes clapper travel | pending_measurement |
| I-CLAP-BELL | clapper assembly | bell | clapper velocity and strike point excite bell | pending_measurement |
| I-BELL-FRAME | bell | tower/frame | static and dynamic loads enter support structure | pending_measurement |
| I-SVC-ACTION | maintenance access | action/transmission | tools and hands reach regulation points | pending_measurement |

## Required Interface Records

Each interface must eventually record:

- input artifact id;
- output artifact id;
- measurement method;
- reviewer;
- observed failure modes;
- whether the value is concept-only, pending measurement, reviewed design, or
  fabrication authority.

## Interface Contracts

### Keyboard To Transmission

- Must preserve expressive control rather than acting as a binary trigger.
- Must expose lost motion for inspection.
- Must not infer travel or force values from concept prose.

### Transmission To Clapper

- Must permit adjustment without pulling clapper into bell contact.
- Must separate guide friction from spring return behavior.
- Must record routing changes before comparing action feel.

### Clapper To Bell

- Must be bell-specific after measured bell authority exists.
- Must not use surrogate tests as final strike-point authority.
- Must verify rebound and non-contact after strike.

### Bell To Frame/Tower

- Must be reviewed structurally from actual bell mass and installation context.
- Must include maintenance and rigging access as part of the interface, not an
  afterthought.

### Service Interface

- Must allow regulation of baton, transmission, adjuster, spring, and clapper
  elements without unsafe reach or destructive disassembly.
