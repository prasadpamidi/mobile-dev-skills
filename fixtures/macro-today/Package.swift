// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "MacroToday",
    defaultLocalization: "en",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [.library(name: "MacroToday", targets: ["MacroToday"])],
    targets: [.target(name: "MacroToday")]
)
