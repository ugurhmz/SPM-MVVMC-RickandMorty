// swift-tools-version: 6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "RMFeatures",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "RMFeatures", targets: ["RMFeatures"]),
    ],
    dependencies: [
        .package(url: "https://github.com/SnapKit/SnapKit.git", .upToNextMajor(from: "5.0.1")),   // 1. Dışarıdan gelen kütüphane
        
        /*
            2. SENİN LOCAL PAKETLERİN (Kardeşler)
            Mantık: Şu an 'Features/RMFeatures' klasöründeyiz.
            ../ diyerek Features klasörüne çıkıyoruz.
            ../ diyerek Packages klasörüne çıkıyoruz.
            Sonra Core/RMCore yoluna giriyoruz.
         */
        .package(path: "../../Core/RMCore"),
        .package(path: "../../UIComponents/RMUI")
    ],
    targets: [
        .target(
            name: "RMFeatures",
            dependencies: [
                "SnapKit",
                // Local paketleri burada Target'a bağlıyoruz
                .product(name: "RMCore", package: "RMCore"),
                .product(name: "RMUI", package: "RMUI")
            ]
        ),
        .testTarget(
            name: "RMFeaturesTests",
            dependencies: ["RMFeatures"]
        ),
    ]
)
