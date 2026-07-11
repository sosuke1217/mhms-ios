# Validation Notes

## Status

**Not Yet Validated**

This reference implementation has not completed MHMS validation studies (`VAL-REQ-R001` …).

## Claims Policy

The app displays:

> This reference implementation is for movement assessment research and development.
> It is not a medical diagnostic tool.

Do not present scores as clinical diagnosis or treatment advice.

## Known Validation Gaps

1. Still-image input is a protocol deviation from multi-phase Reach capture.
2. Vision body pose does not provide true scapular kinematics.
3. Normative reference values are provisional placeholders.
4. Domain scores for compensation / scapular / thoracic are provisional on still images.
5. No test–retest, SEM, or MDC study has been executed for this implementation.

## When Linking Results

Any exported JSON includes:

- `validationStatus: "Not Yet Validated"`
- `protocolDeviations: [...]`
