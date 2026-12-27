// swift-tools-version:5.9
// Swift Package for the HiTechCloud Managed Services SDK. The sources live in swift/; this manifest sits at the
// repository root because SwiftPM resolves packages by git tag from the root.
import PackageDescription

let package = Package(
    name: "HiTechCloudManagedServices",
    platforms: [.iOS(.v15), .macOS(.v12), .tvOS(.v15), .watchOS(.v8)],
    products: [
        .library(name: "HiTechCloudManagedServices", targets: ["HiTechCloudManagedServices"]),
    ],
    targets: [
        .target(
            name: "HiTechCloudManagedServices",
            path: "swift/Sources/HiTechCloudManagedServices"
        ),
        .testTarget(
            name: "HiTechCloudManagedServicesTests",
            dependencies: ["HiTechCloudManagedServices"],
            path: "swift/Tests/HiTechCloudManagedServicesTests"
        ),
        .executableTarget(
            name: "HiTechCloudManagedServicesExample",
            dependencies: ["HiTechCloudManagedServices"],
            path: "swift/Examples/Basic"
        ),
    ]
)
