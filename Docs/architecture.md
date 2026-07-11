# mhms-ios Architecture

## Purpose

Official iOS reference implementation of MHMS **v1.0.0-rc.1**.

This app demonstrates a minimal vertical slice for the **Reach** assessment only.

## Layers

```text
UI (SwiftUI)
    ↓
Pose (Vision + Mapping + Overlay)
    ↓
Reach Assessment Pipeline
    ↓
Core Models / Geometry / Confidence / Export
    ↓
JSON Output
```

## Design Rules

1. Runtime code maps to **Standard/Reach** only — not Research.
2. `overall_reach_score` is an **algorithm output**, not an `RM-###` metric.
3. Confidence and reliability remain separate concepts.
4. Every result records MHMS version, implementation version, validation status, and protocol deviations.
5. Local processing only — no backend, accounts, or cloud storage.

## Module Map

| Module | Responsibility |
| ------ | -------------- |
| `Core/Models` | Shared MHMS data types |
| `Core/Geometry` | Angles, normalization |
| `Core/Confidence` | Landmark / measurement confidence aggregation |
| `Core/Export` | JSON encoding |
| `Pose/Vision` | Apple Vision body pose |
| `Pose/Mapping` | Vision joints → MHMS landmarks |
| `Pose/Overlay` | Landmark drawing |
| `Assessments/Reach` | Reach engines and provisional scoring |
| `Features/*` | Screens |

## Pipeline

```text
Image
→ VNHumanBodyPoseObservation
→ ReachLandmarkMapper
→ ReachFrameValidator
→ ReachMeasurementEngine
→ ReachMetricEngine
→ ReachRuleEngine
→ ReachScoringEngine
→ ReachResultBuilder
→ MHMSAssessmentResult
→ JSON
```
