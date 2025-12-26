// swift-tools-version: 6.1

import PackageDescription

let package = Package(
    name: "RMCore",
    platforms: [.iOS(.v13)], // ios+13,
    products: [
        .library(name: "RMCore", targets: ["RMCore"]) // Bu paketin dışarıya sunduğu Library
    ],
    dependencies: [
        .package(url: "https://github.com/Alamofire/Alamofire.git", .upToNextMajor(from: "5.6.4"))
    ],
    targets: [
        .target(
            name: "RMCore",
            dependencies: ["Alamofire"]
        ),
        .testTarget(
            name: "RMCoreTests",
            dependencies: ["RMCore"]
        )
    ]
)
