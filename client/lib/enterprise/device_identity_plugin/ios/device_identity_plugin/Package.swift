// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "device_identity_plugin",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        .library(name: "device-identity-plugin", targets: ["device_identity_plugin"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "device_identity_plugin",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ],
            linkerSettings: [
                .linkedFramework("DeviceCheck")
            ]
        )
    ]
)
