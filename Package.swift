// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "plot-htmx",
    platforms: [
        .macOS(.v14),
    ],
    products: [
        .library(name: "PlotHTMX", targets: ["PlotHTMX"]),
    ],
    dependencies: [
        .package(url: "https://github.com/samalone/Plot.git", branch: "samalone/all-fixes"),
    ],
    targets: [
        .target(
            name: "PlotHTMX",
            dependencies: [
                .product(name: "Plot", package: "Plot"),
            ]
        ),
        .testTarget(
            name: "PlotHTMXTests",
            dependencies: ["PlotHTMX"]
        ),
    ]
)
