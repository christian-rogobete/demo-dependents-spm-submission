// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "demo-dependents-spm-submission",
    platforms: [
        .macOS(.v12),
    ],
    dependencies: [
        .package(url: "https://github.com/Soneso/stellar-ios-mac-sdk.git", from: "3.4.0"),
    ],
    targets: [
        .executableTarget(
            name: "DemoSPM",
            dependencies: [
                .product(name: "stellarsdk", package: "stellar-ios-mac-sdk"),
            ]
        ),
    ]
)
