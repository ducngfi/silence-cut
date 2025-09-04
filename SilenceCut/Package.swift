// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "SilenceCut",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .executable(name: "SilenceCut", targets: ["SilenceCut"]),
    ],
    dependencies: [],
    targets: [
        .executableTarget(
            name: "SilenceCut",
            dependencies: [],
            resources: [
                .copy("Resources/auto_editor")
            ]
        )
    ]
)