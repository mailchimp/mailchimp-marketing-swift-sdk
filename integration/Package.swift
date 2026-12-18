// swift-tools-version: 5.9

// Integration tests that depend on the SDK as a Swift package and call the
// live Mailchimp Marketing API. See run.sh.

import PackageDescription

let package = Package(
    name: "MailchimpIntegrationTests",
    platforms: [
        .macOS(.v12)
    ],
    dependencies: [
        // The SDK package at the root of this repository. SwiftPM names a
        // local package after its directory, which is the repository name.
        .package(path: "..")
    ],
    targets: [
        .testTarget(
            name: "IntegrationTests",
            dependencies: [
                .product(name: "Mailchimp", package: "mailchimp-marketing-swift-sdk")
            ],
            path: "Tests/IntegrationTests"
        )
    ]
)
