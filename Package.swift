// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Grade1ExamCore",
    platforms: [
        .iOS(.v17),
        .macOS(.v14)
    ],
    products: [
        .library(
            name: "Grade1ExamCore",
            targets: ["Grade1ExamCore"]
        )
    ],
    targets: [
        .target(
            name: "Grade1ExamCore",
            path: "Sources/Grade1ExamCore"
        )
    ]
)
