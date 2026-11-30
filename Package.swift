// swift-tools-version: 5.8
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "Milkbunga",
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .executableTarget(
            name: "Milkbunga",
            path: "Milkbunga",
            exclude: [
                "Extensions/UtilityViews.swift",
                "Views",
                "StatusManager",
                "API",
                "Controllers/IconTheming",
                "Libraries",
                "Preview Content",
                "Assets.xcassets",
                "MilkbungaJailed.entitlements",
                "MilkbungaApp.swift",
                "CLI_Only.swift",
                "Extensions/NSImage++.swift",

                "Scripts/appabeticalJailed",
                "Scripts/homeScreenApps",
                "Scripts/homeScreenAppsNew",
                "Scripts/idevice_id",
                "Scripts/idevicebackup2",
                "Scripts/ideviceinfo",
                "Scripts/idevicename"
            ],
            resources: [
                .process("Windows_Scripts"),
		
		        .process("ControlCenterPresets/DefaultCC.plist"),
		        .process("ControlCenterPresets/RevertCC.plist"),
                .copy("Files")
            ],
            swiftSettings: [
                .unsafeFlags(["-D", "CLI"])
            ]),
    ]
)
