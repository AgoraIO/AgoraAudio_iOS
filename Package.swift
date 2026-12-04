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
        .library(name: "LipSync", targets: ["AgoraLipSyncExtension"]),
    ],
    dependencies: [
        .package(url: "https://github.com/AgoraIO/AgoraInfra_iOS.git", .exact("1.3.16"))
    ],
    targets: [
        .binaryTarget(
            name: "AgoraRtcKit",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.5.3-rc.10/AgoraRtcKit.xcframework.zip",
            checksum: "6bc8bd3d48c71f937f6a4aad02925344b9beea31a443caa7b882d46af8bc3df2"
        ),
        .binaryTarget(
            name: "Agorafdkaac",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.5.3-rc.10/Agorafdkaac.xcframework.zip",
            checksum: "5346ebb510d051a96ecd484887deda4b53c342acea100c64fe9c96a77f2af3c4"
        ),
        .binaryTarget(
            name: "AgoraffmpegExtension",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.5.3-rc.10/AgoraffmpegExtension.xcframework.zip",
            checksum: "1fe984c5ad689d80e695eafdd044ac008c56756b6b407a143bae2e7e2197f0c2"
        ),
        .binaryTarget(
            name: "AgoraSoundTouch",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.5.3-rc.10/AgoraSoundTouch.xcframework.zip",
            checksum: "21e68c8e85429d99946d5ee716c1d8a7ee8fc6d3cc5c87363dd6c63c28dcb5df"
        ),
        .binaryTarget(
            name: "AgoraAiNoiseSuppressionExtension",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.5.3-rc.10/AgoraAiNoiseSuppressionExtension.xcframework.zip",
            checksum: "dbb582b8e88312dc33c3c6fc00f2d2280cb74c55bf4c878404e81118a6edbabf"
        ),
        .binaryTarget(
            name: "AgoraAiNoiseSuppressionLLExtension",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.5.3-rc.10/AgoraAiNoiseSuppressionLLExtension.xcframework.zip",
            checksum: "6e5d35d3108bfa9419687a09c7a1cf0655c47fb4e21b66e023d28899f9d53826"
        ),
        .binaryTarget(
            name: "AgoraAudioBeautyExtension",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.5.3-rc.10/AgoraAudioBeautyExtension.xcframework.zip",
            checksum: "b3da9e91214990297eaa8c13764edf2ba3892ff1cb3911cc161caa1437a3c550"
        ),
        .binaryTarget(
            name: "AgoraSpatialAudioExtension",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.5.3-rc.10/AgoraSpatialAudioExtension.xcframework.zip",
            checksum: "bd152828d99a33a44da5e8c09ad6b603b2d74d65a4aeceec72ac9b87680846f6"
        ),
        .binaryTarget(
            name: "AgoraAiEchoCancellationExtension",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.5.3-rc.10/AgoraAiEchoCancellationExtension.xcframework.zip",
            checksum: "d0866a1edcc56a943cf9224f14e93b34da15f9d9cc30d1243f4edb0e465f7751"
        ),
        .binaryTarget(
            name: "AgoraAiEchoCancellationLLExtension",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.5.3-rc.10/AgoraAiEchoCancellationLLExtension.xcframework.zip",
            checksum: "0a7ef52f75e0e1106ec809060a22e7e4ecd0dcb2ea2717836fe69df29b17d82c"
        ),
        .binaryTarget(
            name: "AgoraLipSyncExtension",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.5.3-rc.10/AgoraLipSyncExtension.xcframework.zip",
            checksum: "f5b0b6e613652e3f5f892809a58f475ea0d402e7abece147629c547e4e2f5eef"
        ),
        .target(
            name: "AgoraInfra_iOS",
            dependencies: [
                .product(name: "AgoraInfra_iOS", package: "AgoraInfra_iOS")
            ]
        )
    ]
)
