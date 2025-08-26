// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "TodoApp",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "TodoApp",
            targets: ["TodoApp"]),
    ],
    dependencies: [
        .package(url: "https://github.com/firebase/firebase-ios-sdk", from: "10.0.0"),
        .package(url: "https://github.com/RevenueCat/purchases-ios", from: "4.0.0")
    ],
    targets: [
        .target(
            name: "TodoApp",
            dependencies: [
                .product(name: "FirebaseAuth", package: "firebase-ios-sdk"),
                .product(name: "FirebaseFirestore", package: "firebase-ios-sdk"),
                .product(name: "RevenueCat", package: "purchases-ios")
            ]),
        .testTarget(
            name: "TodoAppTests",
            dependencies: ["TodoApp"]),
    ]
)