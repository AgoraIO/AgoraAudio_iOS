// swift-tools-version:5.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "AgoraAudio_iOS",
    defaultLocalization: "en",
    platforms: [.iOS(.v9)],
    products: [
        .library(name: "RtcBasic", targets: ["AgoraRtcKit", "Agorafdkaac", "AgoraffmpegExtension", "AgoraSoundTouch", "AgoraInfra_iOS"]),
        .library(name: "AINS", targets: ["AgoraAiNoiseSuppressionExtension"]),
        .library(name: "AINSLL", targets: ["AgoraAiNoiseSuppressionLLExtension"]),
        .library(name: "AudioBeauty", targets: ["AgoraAudioBeautyExtension"]),
        .library(name: "SpatialAudio", targets: ["AgoraSpatialAudioExtension"]),
        .library(name: "AIAEC", targets: ["AgoraAiEchoCancellationExtension"]),
        .library(name: "AIAECLL", targets: ["AgoraAiEchoCancellationLLExtension"]),
    ],
    dependencies: [
        .package(url: "https://github.com/AgoraIO/AgoraInfra_iOS.git", .exact("1.3.16"))
    ],
    targets: [
        .binaryTarget(
            name: "AgoraRtcKit",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.7.1/AgoraRtcKit.xcframework.zip",
            checksum: "a2610929d7160edb29e164db9b623a72aa8ba7f97de73f44abbcf028077123b9"
        ),
        .binaryTarget(
            name: "Agorafdkaac",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.7.1/Agorafdkaac.xcframework.zip",
            checksum: "67c19f3adbe96808b475de1db4e0cab9b9fdfeae11b8db2db8ba72480bf5ec7a"
        ),
        .binaryTarget(
            name: "AgoraffmpegExtension",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.7.1/AgoraffmpegExtension.xcframework.zip",
            checksum: "8cf5a08e0fd061e4459ccddfd5384163e5ceb1df375ac48724e0dedf58c5f7d0"
        ),
        .binaryTarget(
            name: "AgoraSoundTouch",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.7.1/AgoraSoundTouch.xcframework.zip",
            checksum: "2e8bce359706d2c8899829912181e6e1824b847cf42523ed8076ef04032d62d6"
        ),
        .binaryTarget(
            name: "AgoraAiNoiseSuppressionExtension",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.7.1/AgoraAiNoiseSuppressionExtension.xcframework.zip",
            checksum: "c73d30a16165a5ae7e2e9e39b90d2ed529d09c501fd93fb387a50a9d490c0c71"
        ),
        .binaryTarget(
            name: "AgoraAiNoiseSuppressionLLExtension",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.7.1/AgoraAiNoiseSuppressionLLExtension.xcframework.zip",
            checksum: "3163eb09c721bbe60e36c6228a37fb1dbb9cacbd5e1010141aa7c3397fb892cc"
        ),
        .binaryTarget(
            name: "AgoraAudioBeautyExtension",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.7.1/AgoraAudioBeautyExtension.xcframework.zip",
            checksum: "4e1d6bce49019f3e5898d2acdab48127b6105bac19cf228ac3b61f85fa318b1a"
        ),
        .binaryTarget(
            name: "AgoraSpatialAudioExtension",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.7.1/AgoraSpatialAudioExtension.xcframework.zip",
            checksum: "5a9a09b0cd6cdd920c952f36534212db48965902bd801a190e3c5bccaaa2412a"
        ),
        .binaryTarget(
            name: "AgoraAiEchoCancellationExtension",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.7.1/AgoraAiEchoCancellationExtension.xcframework.zip",
            checksum: "431f235b3715df57c8305bb7986f0d5c64bb78d077f76cfc47f4983b60fcb702"
        ),
        .binaryTarget(
            name: "AgoraAiEchoCancellationLLExtension",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.7.1/AgoraAiEchoCancellationLLExtension.xcframework.zip",
            checksum: "ee626d05fee2d030dc567f52927dbbd6d1fe2375ac15b2a6974abab2c1e98d12"
        ),
        .target(
            name: "AgoraInfra_iOS",
            dependencies: [
                .product(name: "AgoraInfra_iOS", package: "AgoraInfra_iOS")
            ]
        )
    ]
)
