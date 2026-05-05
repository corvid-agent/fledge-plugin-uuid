// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "fledge-plugin-uuid",
    platforms: [.macOS(.v13)],
    targets: [
        .executableTarget(
            name: "fledge-plugin-uuid",
            path: "Sources"
        )
    ]
)
