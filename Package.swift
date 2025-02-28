// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "CaseConverter",
    products: [
        .library(
            name: "CaseConverter",
            targets: ["CaseConverter"]),
    ],
    targets: [
        .target(
            name: "CaseConverter"),
        .testTarget(
            name: "CaseConverterTests",
            dependencies: ["CaseConverter"]
        ),
    ]
)
