// swift-tools-version:5.7
import PackageDescription

let package = Package(
    name: "Texture",
    platforms: [.iOS(.v14)],
    products: [
        .library(name: "TextureIGListKit", targets: ["Texture"]) // include IGListKit support in the single target
    ],
    dependencies: [
        .package(url: "https://github.com/Instagram/IGListKit.git", from: "4.0.0")
    ],
    targets: [
        .target(
            name: "Texture",
            dependencies: [
                .product(name: "IGListKit", package: "IGListKit")
            ],
            path: "Source",
            publicHeadersPath: ".",
            cSettings: [
                .headerSearchPath("Private"),
                .headerSearchPath("Details"),
                .headerSearchPath("Base"),
                .headerSearchPath("Layout")
            ]
        )
    ]
)
