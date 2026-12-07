// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "MessagePack",
    platforms: [
        .iOS(.v17),
        .watchOS(.v9),
    ],
    products: [
        .library(
            name: "MessagePack",
            targets: ["MessagePack"]
        ),
    ],
    targets: [
        // msgpack-c's C sources are compiled into this target; its headers stay private to it.
        .target(
            name: "MessagePack",
            path: ".",
            sources: [
                "msgpack-objc/MessagePack.m",
                "msgpack-c/src",
            ],
            publicHeadersPath: "msgpack-objc/include",
            cSettings: [
                .headerSearchPath("msgpack-c/include"),
            ]
        ),
        .testTarget(
            name: "MessagePackTests",
            dependencies: ["MessagePack"],
            path: "Tests",
            exclude: ["Info.plist"],
            resources: [
                .copy("testdata.json"),
                .copy("testdata.msgpack"),
            ]
        ),
    ]
)
