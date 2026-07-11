// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "MHMSReference",
    platforms: [
        .iOS(.v17),
        .macOS(.v14)
    ],
    products: [
        .library(name: "MHMSCore", targets: ["MHMSCore"])
    ],
    targets: [
        .target(
            name: "MHMSCore",
            path: "MHMSReference",
            sources: [
                "Core",
                "Pose/Mapping",
                "Assessments/Reach/Models",
                "Assessments/Reach/Metrics",
                "Assessments/Reach/Rules",
                "Assessments/Reach/Algorithms",
                "Assessments/Reach/Presentation"
            ]
        ),
        .testTarget(
            name: "MHMSCoreTests",
            dependencies: ["MHMSCore"],
            path: "Tests/MHMSCoreTests"
        )
    ]
)
