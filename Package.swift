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
                .product(name: "IGListKit", package: "IGListKit"),
                .product(name: "IGListDiffKit", package: "IGListKit")
            ],
            path: "Source",
            publicHeadersPath: ".",
            cSettings: [
                .headerSearchPath("Private"),
                .headerSearchPath("Details"),
                .headerSearchPath("Details/Transactions"),
                .headerSearchPath("Base"),
                .headerSearchPath("Layout")
            ],
            cxxSettings: [
                .headerSearchPath("Private"),
                .headerSearchPath("Details"),
                .headerSearchPath("Details/Transactions"),
                .headerSearchPath("Base"),
                .headerSearchPath("Layout")
            ]
        )
    ],
    cLanguageStandard: .c11,
    cxxLanguageStandard: .cxx11
)
