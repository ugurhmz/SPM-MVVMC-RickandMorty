// swift-tools-version: 6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "RMUI",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "RMUI", targets: ["RMUI"]),
    ],
    dependencies: [
        .package(url: "https://github.com/SnapKit/SnapKit.git", .upToNextMajor(from: "5.0.1")),
        .package(url: "https://github.com/onevcat/Kingfisher.git", .upToNextMajor(from: "8.0.0"))
    ],
    targets: [
        .target(
            name: "RMUI",
            dependencies: ["SnapKit", "Kingfisher"] // <--- Bu kütüphaneleri kullanacağız
        ),
        .testTarget(
            name: "RMUITests",
            dependencies: ["RMUI"]
        ),
    ]
)
