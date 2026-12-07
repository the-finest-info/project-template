// swift-tools-version: 6.0
import PackageDescription

let package = Package(
  name: "__PROJECT__",
  platforms: [.macOS(.v14)],
  products: [
    .executable(name: "__PROJECT__", targets: ["__PACKAGE__"])
  ],
  targets: [
    .target(name: "Greeter"),
    .executableTarget(name: "__PACKAGE__", dependencies: ["Greeter"]),
    .testTarget(name: "GreeterTests", dependencies: ["Greeter"]),
    .testTarget(name: "BlackboxTests"),
  ]
)
