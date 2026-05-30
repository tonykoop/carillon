<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# Carillon

Status: L3-candidate V5 packet (deepened: protocols, tolerances, assembly, FMEA)...

This repository is a V5 L2 build-packet candidate for a carillon: a set of tuned bronze tower bells played from a baton-and-pedal keyboard through mechanical transmission to external clappers.

This packet is organized for review and prototype planning, not fabrication. It contains no fabricated bell dimensions, bell weights, profiles, partial targets, tuning table, transmission lengths, tower loads, CAD geometry, DXF coordinates, or measured validation data. All bell founding, tuning, clapper geometry, keyboard action, tower structure, and acoustic claims remain pending measurement and expert review.

## Packet Map

- `design.md` - real mechanism, bell/action intent, and validation questions.
- `bom.csv` - review BOM and action/tower subsystem families.
- `cut-list.csv` - pending-measurement action mule and future artifact planning surface.
- `visual-output-register.csv` - V5 authority register; every row is concept-only or pending measurement.
- `cad/mcp-session-log.md` - provenance stub; no MCP or CAD session was run.
- `decision-record.md` - qmd Step 0, decisions, open questions, and promotion gates.

## L2 Review Scope

The next useful step is a non-sounding action mule: baton travel, pedal leverage, wire routing, return springs, clapper clearance, and mechanical lost motion. The L2 packet separates that action-mule path from later bell founding, tuning, tower engineering, and bronze casting work. Nothing here authorizes cutting, casting, tuning, or tower loading.
