import Foundation

public enum ReachResultBuilder {
    public static func build(
        frame: MHMSFrame,
        validation: ReachFrameValidation,
        measurements: [MHMSMeasurement],
        metrics: [MHMSMetricResult],
        scores: ReachScoringEngine.ScoreBundle,
        ruleFlags: [String]
    ) -> MHMSAssessmentResult {
        let landmarkConf = ConfidenceAggregator.meanConfidence(of: frame.landmarks.presentLandmarks)
        let measurementConf = metrics.first(where: { $0.metricID == "RM-104" })?.confidence ?? landmarkConf
        let overallConf = ConfidenceAggregator.aggregate(
            landmarkConfidence: landmarkConf,
            measurementConfidence: measurementConf
        )

        var deviations = validation.warnings
        deviations.append(contentsOf: scores.notes)
        deviations.append("Pose backend: Apple Vision body pose (no true scapular landmarks).")

        let metadata = MHMSProtocolMetadata(
            protocolDeviations: Array(Set(deviations)).sorted(),
            captureMode: frame.sourceDescription
        )

        let confidence = MHMSConfidenceResult(
            overallConfidence: overallConf,
            landmarkConfidence: landmarkConf,
            measurementConfidence: measurementConf,
            romConfidence: metrics.first(where: { $0.metricID == "RM-104" })?.confidence,
            notes: [
                "Confidence is separate from reliability statistics.",
                "Reliability (ICC/SEM/MDC) is Not Yet Validated for this implementation."
            ]
        )

        return MHMSAssessmentResult(
            metadata: metadata,
            measurements: measurements,
            metrics: metrics,
            domainScores: scores.domainScores,
            overallReachScore: scores.overallReachScore,
            confidence: confidence,
            landmarks: frame.landmarks,
            ruleFlags: ruleFlags
        )
    }

    public static func runPipeline(frame: MHMSFrame) -> MHMSAssessmentResult {
        let validation = ReachFrameValidator.validate(frame)
        let measurements = ReachMeasurementEngine.measure(frame: frame, validation: validation)
        let metrics = ReachMetricEngine.metrics(
            measurements: measurements,
            landmarks: frame.landmarks,
            validation: validation
        )
        let scores = ReachScoringEngine.score(metrics: metrics)
        let rules = ReachRuleEngine.evaluate(metrics: metrics)
        return build(
            frame: frame,
            validation: validation,
            measurements: measurements,
            metrics: metrics,
            scores: scores,
            ruleFlags: rules
        )
    }
}
