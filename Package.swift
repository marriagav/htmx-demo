// swift-tools-version:6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "htmx-demo",
    platforms: [.macOS(.v15), .iOS(.v18), .tvOS(.v18)],
    products: [
        .executable(name: "App", targets: ["App"]),
    ],
    dependencies: [
        .package(url: "https://github.com/hummingbird-project/hummingbird.git", from: "2.0.0"),
        .package(url: "https://github.com/apple/swift-configuration.git", from: "1.0.0", traits: [.defaults, "CommandLineArguments"]),
        .package(url: "https://github.com/hummingbird-community/hummingbird-elementary.git", from: "0.5.1"),
        .package(url: "https://github.com/elementary-swift/elementary-htmx", from: "0.5.1"),
    ],
    targets: [
        .executableTarget(name: "App",
                          dependencies: [
                              .product(name: "Configuration", package: "swift-configuration"),
                              .product(name: "Hummingbird", package: "hummingbird"),
                              .product(name: "HummingbirdElementary", package: "hummingbird-elementary"),
                              .product(name: "ElementaryHTMX", package: "elementary-htmx"),
                          ],
                          path: "Sources/App"),
        .testTarget(name: "AppTests",
                    dependencies: [
                        .byName(name: "App"),
                        .product(name: "HummingbirdTesting", package: "hummingbird"),
                    ],
                    path: "Tests/AppTests"),
    ]
)
