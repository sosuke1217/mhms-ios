# mhms-ios

Official **iOS reference implementation** of the Mobilis Human Movement Standard (**MHMS v1.0.0-rc.1**).

| Field | Value |
| ----- | ----- |
| Implementation version | `0.1.0` |
| MHMS Standard | `v1.0.0-rc.1` |
| Supported assessment | **Reach** only |
| Validation status | **Not Yet Validated** |
| Processing | Local only (no backend, accounts, or cloud) |

---

## Purpose

`mhms-ios` is a minimal, traceable vertical slice that shows how an iOS app can:

1. Capture / select an image
2. Detect body pose landmarks (Apple Vision)
3. Map joints into the MHMS coordinate / landmark model
4. Compute Reach Standard Metrics (`RM-###`)
5. Produce **Overall Reach Score** as algorithm output (`overall_reach_score`)
6. Display results with confidence + validation status
7. Export JSON

This is a **reference implementation for research and development**. It is **not** a medical diagnostic tool.

---

## Supported Assessment

| Assessment | Status |
| ---------- | ------ |
| Reach | Milestone 1 — provisional still-image pipeline |
| Fold | Not implemented |
| Hip | Not implemented |
| Rotate | Not implemented |
| Cross | Not implemented |

---

## Relationship to MHMS Standard

Runtime logic maps to the **frozen** MHMS specification repository:

- Normative: `Standard/Reach/**`
- Execution guidance: `Assessment/Reach/**`
- Do **not** read `Research/**` from runtime code

See:

- `Docs/architecture.md`
- `Docs/mhms_standard_mapping.md`
- `Docs/validation_notes.md`

### Important rules implemented

- `overall_reach_score` is an **algorithm output**, not an `RM-###` Standard Metric
- Confidence and reliability remain separate
- Every result records MHMS version, assessment name, implementation version, timestamp, landmark confidence, metrics, overall score, validation status, and protocol deviations

---

## Current Limitations

1. Still-image input (Photos) — protocol deviation from multi-phase Reach capture
2. Vision body pose does not provide true scapular landmarks
3. Compensation / scapular / thoracic domain scores are provisional placeholders
4. Normative ROM references are provisional (**Not Yet Validated**)
5. No camera live capture yet (image picker only)
6. Fold / Hip / Rotate / Cross not implemented

---

## Validation Status

**Not Yet Validated**

No MHMS `VAL-###` study has been executed for this implementation. Thresholds and weights are provisional.

---

## Setup

### Requirements

- macOS with Xcode 15+
- iOS 17+ simulator or device
- Photo library permission (for test image selection)

### Open the app

```bash
cd mhms-ios
open MHMSReference.xcodeproj
```

Select an iOS 17+ simulator, set your Development Team if needed, then Run.

### Run unit tests (core library)

```bash
cd mhms-ios
swift test
```

`Package.swift` builds `MHMSCore` (models, geometry, Reach engines) without UI/Vision app targets.

---

## Architecture

```text
Home → Image Selection → Landmark Review → Reach Result → JSON Export

Camera / Image
→ Vision body pose
→ ReachLandmarkMapper
→ ReachFrameValidator
→ ReachMeasurementEngine
→ ReachMetricEngine
→ ReachRuleEngine
→ ReachScoringEngine
→ ReachResultBuilder
→ Result Screen + JSON
```

Repository layout:

```text
mhms-ios/
├── Docs/
├── MHMSReference/
│   ├── App/
│   ├── Core/
│   ├── Pose/
│   ├── Assessments/Reach/
│   ├── Features/
│   └── Resources/
├── Tests/MHMSCoreTests/
├── Package.swift
└── MHMSReference.xcodeproj
```

---

## Safety Disclaimer

```text
This reference implementation is for movement assessment research and development.
It is not a medical diagnostic tool.
```

The disclaimer is shown on Home, Capture, and Results screens.

---

## Roadmap

1. Live camera capture + multi-frame Reach phases
2. Stronger compensation / thoracic proxies within Vision limits
3. Link validation study results when available
4. Add Fold / Hip / Rotate / Cross after Reach stabilizes
5. Conformance checklist automation against MHMS Standard packages

---

## License

MIT — see `LICENSE`.
