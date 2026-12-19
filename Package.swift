// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ChessAssistant",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "ChessAssistantCore", targets: ["ChessAssistantCore"]),
        .executable(name: "ChessAssistantDemo", targets: ["ChessAssistantDemo"])
    ],
    targets: [
        .target(name: "ChessAssistantCore"),
        .executableTarget(name: "ChessAssistantDemo", dependencies: ["ChessAssistantCore"]),
        .testTarget(name: "ChessAssistantCoreTests", dependencies: ["ChessAssistantCore"])
    ]
)
