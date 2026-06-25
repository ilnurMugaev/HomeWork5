// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "AppCoreServices",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(
            name: "AppCoreServices",
            targets: ["AppCoreServices"]
        ),
    ],
    targets: [
        .target(
            name: "AppCoreServices",
            path: "Sources/AppCoreServices"
        ),
    ]
)
