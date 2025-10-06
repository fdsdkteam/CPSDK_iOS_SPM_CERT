// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "CPSDK_iOS_SPM_CERT",
    platforms: [
        .iOS(.v13) // Minimum iOS version to support Lottie
    ],
    products: [
        .library(
            name: "CPSDK_iOS_SPM_CERT",
            targets: ["PaymentSDK", "PayWithMyBank", "RLTMXProfiling", "CPSDK_iOS_SPM_CERT"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/airbnb/lottie-spm.git", from: "4.5.0")
    ],
    targets: [
        .binaryTarget(
            name: "PaymentSDK",
            url: "https://github.com/fdsdkteam/CPSDK_iOS_SPM_CERT/releases/download/1.5.1/PaymentSDK_v1.5.1.xcframework.zip",
            checksum: "6efe566a2d58461c30a1e7fd5e06935bf43a0ff4189d2a2f99b1ed0a6c10918f"
        ),
        .binaryTarget(
            name: "PayWithMyBank",
            url: "https://github.com/fdsdkteam/CPSDK_iOS_SPM_CERT/releases/download/1.5.1/PayWithMyBank_v2.3.0.xcframework.zip",
            checksum: "b467822c1976fd95a7e6139e4f3789e670d19a9b3f703b52ec4c6b9ea02db191"
        ),
        .binaryTarget(
            name: "RLTMXProfiling",
            url: "https://github.com/fdsdkteam/CPSDK_iOS_SPM_CERT/releases/download/1.5.1/RLTMXProfiling_v6.3.70.xcframework.zip",
            checksum: "84a6e3395e0f981d14ad58e95459edbc24db555508d6b6255d0adc7dd30a38cf"
        ),
        .target(
            name: "CPSDK_iOS_SPM_CERT",
            dependencies: [
                "PaymentSDK",
                "PayWithMyBank",
                "RLTMXProfiling",
                .product(name: "Lottie", package: "lottie-spm")
            ],
            path: "Sources"
        ),
        .testTarget(
            name: "CPSDK_iOS_SPM_CERTTests",
            dependencies: ["CPSDK_iOS_SPM_CERT"],
            path: "Tests"
        )
    ]
)



