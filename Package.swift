// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorCommunityBackgroundGeolocation",
    platforms: [.iOS(.v12)],
    products: [
        .library(
            name: "CapacitorCommunityBackgroundGeolocation",
            targets: ["BackgroundGeolocationPlugin"]
        )
    ],
    dependencies: [
        // Accept Capacitor 7 OR 8. Original upstream pins `from: "7.0.0"`
        // which translates to a 7.x range and prevents the plugin from
        // resolving alongside @capacitor/push-notifications@8 (which
        // requires capacitor-swift-pm 8.x). Source-level Capacitor APIs
        // are unchanged between 7.x and 8.x for plugin authors.
        .package(
            url: "https://github.com/ionic-team/capacitor-swift-pm.git",
            "7.0.0"..<"9.0.0"
        )
    ],
    targets: [
        .target(
            name: "BackgroundGeolocationPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor-swift-pm"),
                .product(name: "Cordova", package: "capacitor-swift-pm")
            ],
            path: "ios/Plugin/Swift"
        )
    ]
)
