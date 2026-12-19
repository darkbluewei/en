// swift-tools-version: 5.10
import PackageDescription

let package = Package(
    name: "SpeakFlow",
    platforms: [
        .macOS(.v14)
    ],
    products: [
        .executable(name: "SpeakFlow", targets: ["SpeakFlow"])
    ],
    targets: [
        .executableTarget(
            name: "SpeakFlow",
            path: "Sources/SpeakFlow"
        )
    ]
)
