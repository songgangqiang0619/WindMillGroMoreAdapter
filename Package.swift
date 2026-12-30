// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillGroMoreAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "GroMoreAdapter", targets: ["GroMoreAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK.git", exact: "5.12.2"),
        .package(url: "https://github.com/volcengine/Ads-CN.git", exact: "7.9.9")
    ],
    targets: [
        .binaryTarget(name: "WindMillGroMoreAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/product/sha256/323d82de30577df4fd970c5fb8dd2650711a1322bf25071c66aa0719101c8297/WindMillGroMoreAdapter.xcframework.zip", checksum: "323d82de30577df4fd970c5fb8dd2650711a1322bf25071c66aa0719101c8297"),
        .target(name: "GroMoreAdapterSupport", dependencies: [
            .target(name: "WindMillGroMoreAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk"),
            .product(name: "CSJMediation", package: "ads-cn"),
            .product(name: "BUAdSDK", package: "ads-cn")
        ])
    ]
)
