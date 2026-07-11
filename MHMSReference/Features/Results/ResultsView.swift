import SwiftUI

struct ResultsView: View {
    @EnvironmentObject private var session: AppSession
    @State private var showJSON = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text(MHMSConstants.safetyDisclaimer)
                    .font(.caption)
                    .foregroundStyle(.secondary)

                if let result = session.result {
                    Group {
                        LabeledContent("MHMS Standard", value: result.metadata.mhmsStandardVersion)
                        LabeledContent("Assessment", value: result.metadata.assessmentName)
                        LabeledContent("Implementation", value: result.metadata.implementationVersion)
                        LabeledContent("Validation", value: result.metadata.validationStatus)
                    }
                    .font(.subheadline)

                    Divider()

                    Text("Standard Metrics (RM-###)")
                        .font(.headline)
                    ForEach(result.metrics, id: \.metricID) { metric in
                        VStack(alignment: .leading, spacing: 2) {
                            Text("\(metric.metricID) — \(metric.name)")
                                .font(.subheadline.bold())
                            Text(valueText(metric))
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                        }
                        .padding(.vertical, 2)
                    }

                    Divider()

                    Text("Overall Reach Score (algorithm output)")
                        .font(.headline)
                    Text(result.overallReachScore.map { String(format: "%.1f" , $0) } ?? "—")
                        .font(.largeTitle.bold())
                    Text("Field: overall_reach_score — not an RM metric ID")
                        .font(.caption)
                        .foregroundStyle(.secondary)

                    Divider()

                    Text("Measurement Confidence")
                        .font(.headline)
                    Text(String(format: "%.0f%%", result.confidence.overallConfidence * 100))
                        .font(.title2)

                    Text("Validation Status: \(result.metadata.validationStatus)")
                        .foregroundStyle(.orange)

                    if !result.metadata.protocolDeviations.isEmpty {
                        Text("Protocol Deviations")
                            .font(.headline)
                        ForEach(result.metadata.protocolDeviations, id: \.self) { d in
                            Text("• \(d)")
                                .font(.caption)
                        }
                    }

                    Button("Export JSON") { showJSON = true }
                        .buttonStyle(.borderedProminent)
                } else {
                    Text("No result.")
                }
            }
            .padding()
        }
        .navigationTitle("Reach Result")
        .sheet(isPresented: $showJSON) {
            NavigationStack {
                ScrollView {
                    Text(session.jsonExport ?? "{}")
                        .font(.system(.footnote, design: .monospaced))
                        .padding()
                        .textSelection(.enabled)
                }
                .navigationTitle("JSON Export")
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        ShareLink(item: session.jsonExport ?? "") {
                            Image(systemName: "square.and.arrow.up")
                        }
                    }
                }
            }
        }
    }

    private func valueText(_ metric: MHMSMetricResult) -> String {
        let v = metric.value.map { String(format: "%.2f", $0) } ?? "nil"
        return "\(v) \(metric.unit) · \(metric.status)"
    }
}
