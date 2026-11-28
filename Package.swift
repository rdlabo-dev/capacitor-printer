// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "RdlaboCapacitorPrinter",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "RdlaboCapacitorPrinter",
            targets: ["PrinterPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0-rc.1")
    ],
    targets: [
        .target(
            name: "PrinterPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/PrinterPlugin"),
        .testTarget(
            name: "PrinterPluginTests",
            dependencies: ["PrinterPlugin"],
            path: "ios/Tests/PrinterPluginTests")
    ]
)
