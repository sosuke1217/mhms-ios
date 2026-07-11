# MHMS Standard Mapping

Source of truth: frozen MHMS repository **v1.0.0-rc.1**.

Runtime code SHALL reference Standard/Assessment documents only.

## Version Pins

| Field | Value |
| ----- | ----- |
| MHMS Standard | `v1.0.0-rc.1` |
| Reach Standard package | `v0.3.0-alpha` (within MHMS RC1 freeze) |
| Implementation | `mhms-ios 0.1.0` |
| Validation Status | `Not Yet Validated` |

## Document Mapping

| Implementation component | MHMS document |
| ------------------------ | ------------- |
| Landmark requirements | `Assessment/Reach/landmarks.md` |
| Metrics RM-101… | `Standard/Reach/metrics/*` |
| Rules RR-### | `Standard/Reach/rules/*` |
| ROM scoring | `Standard/Reach/algorithms/rom_scoring_algorithm.md` |
| Overall score | `Standard/Reach/algorithms/overall_scoring_algorithm.md` |
| Output shape | `Standard/Reach/specification/output_specification.md` |
| Capture guidance | `Assessment/Reach/capture_protocol.md` |

## Metric IDs Implemented (provisional)

| ID | Name | Milestone support |
| -- | ---- | ----------------- |
| RM-101 | Shoulder Flexion Angle | Computed from landmarks when available |
| RM-102 | Peak Elevation | Same peak elevation proxy as RM-101 for still image |
| RM-103 | Bilateral Flexion Difference | When both sides available |
| RM-104 | ROM Confidence | Aggregated landmark confidence |
| RM-601 | Assessment Confidence | Overall confidence pathway |

## Algorithm Output (not a metric ID)

| Field | Notes |
| ----- | ----- |
| `overall_reach_score` | Weighted domain scores; provisional weights from overall scoring algorithm |

Default provisional weights (Not Yet Validated):

| Domain | Weight |
| ------ | ------ |
| ROM | 0.35 |
| Compensation | 0.30 |
| Scapular | 0.20 |
| Thoracic | 0.15 |

Compensation / scapular / thoracic domain scores are **provisional placeholders** in v0.1.0 (still-image limitation) and are flagged as protocol deviations.
