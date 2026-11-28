// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "SR66UIButton",
    
    platforms: [
        .iOS(.v13)
    ],
    
    products: [
        .library(
            name: "SR66UIButton",
            targets: ["SR66UIButton"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/harrisonkong/SR66UIViewAutoCornerExtension",
            from: "1.0.0"
        ),
        .package(
            url: "https://github.com/harrisonkong/SR66UIViewLengthCalculationBasis",
            from: "1.0.0"
        )
    ],
    targets: [
        .target(
            name: "SR66UIButton",
            dependencies: [
                .product(
                    name: "SR66UIViewAutoCornerExtension",
                    package: "SR66UIViewAutoCornerExtension"
                ),
                .product(
                    name: "SR66UIViewLengthCalculationBasis",
                    package: "SR66UIViewLengthCalculationBasis"
                )
            ]
        )
    ]
)
