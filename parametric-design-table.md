<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# Parametric Design Table

Status: L2 (deepened, not promoted) symbolic table. Relationships below are symbolic only.
No absolute dimensions, frequencies, loads, masses, clearances, or tuning values
are supplied.

| parameter id | symbolic relationship | authority | notes |
| --- | --- | --- | --- |
| P-001 | `baton_travel = k_baton_to_clapper * required_clapper_travel` | pending_measurement | `k_baton_to_clapper` must be measured on an action mule. |
| P-002 | `lost_motion_allowance = f(adjuster_range, guide_friction, return_behavior)` | pending_measurement | Relationship only; no clearance value is released. |
| P-003 | `pedal_leverage = f(player_force_limit_pending, bass_clapper_load_pending)` | pending_measurement | Both inputs require measurement or specialist review. |
| P-004 | `guide_count = f(transmission_route_complexity, allowable_friction_pending)` | pending_measurement | No route length or spacing is specified. |
| P-005 | `return_spring_margin = f(clapper_return_requirement, transmission_drag_pending)` | pending_measurement | Spring selection remains blocked until mule testing. |
| P-006 | `clapper_clearance = f(bell_strike_point_review, rebound_behavior_pending)` | pending_measurement | Bell-specific and not valid before measured bell authority exists. |
| P-007 | `frame_load_case = f(bell_mass_record, dynamic_strike_load_pending, service_access_requirement)` | pending_measurement | Requires structural engineering review. |
| P-008 | `maintenance_access_envelope = f(adjuster_locations, tool_clearance_pending, safe_reach_pending)` | pending_measurement | Symbolic service relationship only. |
| P-009 | `bell_profile_authority = f(foundry_record, tuner_measurement, reviewer_signoff)` | pending_measurement | No profile or partial target is supplied. |
| P-010 | `tuning_record_status = f(measured_partials, environmental_notes, tuner_review)` | pending_measurement | No frequency values are included. |

## Use Policy

- Treat every coefficient and function as unresolved until measured or reviewed.
- Do not export these relationships to CAD, DXF, or cut files as fabrication
  authority.
- Any future numeric value must cite the measurement protocol record that
  promoted it out of `pending_measurement`.
