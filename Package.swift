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
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.5.3-rc.12/AgoraRtcKit.xcframework.zip",
            checksum: "29e546a26c39d77883b615674f3dc38e606710fbb6fbd88d1841654523652bbd"
        ),
        .binaryTarget(
            name: "Agorafdkaac",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.5.3-rc.12/Agorafdkaac.xcframework.zip",
            checksum: "8a8b2fc2f58c563e5672961fe1a9f2ec4939f30f31c142a6e62a8bd672b0c45a"
        ),
        .binaryTarget(
            name: "AgoraffmpegExtension",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.5.3-rc.12/AgoraffmpegExtension.xcframework.zip",
            checksum: "a91d5079e59ed474a3780bc02d4bf477eed23035eb9c90831ed31685885c67a7"
        ),
        .binaryTarget(
            name: "AgoraSoundTouch",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.5.3-rc.12/AgoraSoundTouch.xcframework.zip",
            checksum: "6b70d2029d386970d41477414a5b080e862ce92f90d03205d1108b0ceacc867b"
        ),
        .binaryTarget(
            name: "AgoraAiNoiseSuppressionExtension",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.5.3-rc.12/AgoraAiNoiseSuppressionExtension.xcframework.zip",
            checksum: "56d89276f1f2979c81b2f9da582382e10b725f7d75560b4aa70898c1ca942bf5"
        ),
        .binaryTarget(
            name: "AgoraAiNoiseSuppressionLLExtension",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.5.3-rc.12/AgoraAiNoiseSuppressionLLExtension.xcframework.zip",
            checksum: "0764a9ab44a8a7302208e6ba8229ef68bdafe89eb31813ec15fabbdf6a4a2287"
        ),
        .binaryTarget(
            name: "AgoraAudioBeautyExtension",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.5.3-rc.12/AgoraAudioBeautyExtension.xcframework.zip",
            checksum: "47ca368d96b2b052a8ed840cd2f99e934bcbbad425930f24d60b7d8b8e5759c1"
        ),
        .binaryTarget(
            name: "AgoraSpatialAudioExtension",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.5.3-rc.12/AgoraSpatialAudioExtension.xcframework.zip",
            checksum: "5eaaef1bc13dd964971cf188b894e5f88c71a31b6d5e85239311f68337fa13f4"
        ),
        .binaryTarget(
            name: "AgoraAiEchoCancellationExtension",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.5.3-rc.12/AgoraAiEchoCancellationExtension.xcframework.zip",
            checksum: "1a80f83056f154990d2f79bd2403d6cebbf28f70cdfe8afaea658a2d6d63a124"
        ),
        .binaryTarget(
            name: "AgoraAiEchoCancellationLLExtension",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.5.3-rc.12/AgoraAiEchoCancellationLLExtension.xcframework.zip",
            checksum: "d87f6aa63b401739fb55ec1f2245059ed212a40e2af8c65ba15c1aaa79ffea1b"
        ),
        .binaryTarget(
            name: "AgoraLipSyncExtension",
            url: "https://download.agora.io/swiftpm/AgoraAudio_iOS/4.5.3-rc.12/AgoraLipSyncExtension.xcframework.zip",
            checksum: "ef7a5e29abdeaa013700839882a75a4078ac65544a2a0a2df76935f199e6825e"
        ),
        .target(
            name: "AgoraInfra_iOS",
            dependencies: [
                .product(name: "AgoraInfra_iOS", package: "AgoraInfra_iOS")
            ]
        )
    ]
)
