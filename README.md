<p align="center">
    <img src="Resources/Icon.png" alt="Project Icon" width="250" />
</p>

<p align="center">
    <img src="https://img.shields.io/github/v/release/Kankoda/Langlot?color=forestgreen&sort=semver" alt="Version" />
    <img src="https://img.shields.io/badge/swift-6.2-orange.svg" alt="Swift 6.2" />
    <a href="https://kankoda.github.io/Langlot"><img src="https://img.shields.io/badge/documentation-read-blue.svg" alt="Documentation" /></a>
    <a href="https://kankoda.com/sdks/langlot"><img src="https://img.shields.io/badge/license-commercial-red.svg" alt="Commercially Licensed" /></a>
</p>


# Langlot

Langlot is an on-device autocomplete & autocorrection SDK for all major Apple platforms, as well as for [Android][Android].

Langlot suggests words and fixes typos while the user types, and can predict the next word before it's typed. It supports many languages and runs entirely on-device, which means that it's fast, works offline, and never sends what the user types to a server.



## Installation

Langlot can be installed with the Swift Package Manager:

```
https://github.com/Kankoda/Langlot.git
```

This package requires a license to be used. You can sign up for a free or paid license from the [website][Website], then register it as described in the [getting-started guide][Getting-Started].



## Supported Platforms

Langlot supports iOS 17, macOS 15, tvOS 17, watchOS 10, and visionOS 1.

Langlot is also available for Android. See the [Android repository][Android] for more information.



## Getting Started

You must first use your license to unlock the SDK:

```swift
try await Langlot.registerLicense(.gumroad(licenseKey: "your-license-key"))
```

You can also use the `.langlotLicense(...)` view modifier on your app's root view, to automatically register your license on app launch:

```swift
@main
struct MyApp: App {

    var body: some Scene {
        WindowGroup {
            ContentView()
                .langlotLicense(.gumroad(licenseKey: "...")) { result in
                    // Optional result handler
                }
        }
    }
}
```

You can now start using the Langlot engine to make predictions on any text. See the [getting-started guide][Getting-Started] for more information.



## Documentation

The [online documentation][Documentation] has a thorough getting-started guide, detailed feature articles, code samples, etc.



## Contact

This package is developed by [Kankoda][Kankoda] in Stockholm, Sweden. Feel free to [reach out][Email] if you have any questions or feedback, or if you need support integrating this package into your app.



## Commercial License

This package requires a license to be used. You can sign up on the [product website][Website] or the [online license store][LicenseStore].



[Email]: mailto:info@kankoda.com
[Kankoda]: https://kankoda.com
[Website]: https://kankoda.com/sdks/langlot
[Android]: https://github.com/Kankoda/Langlot-Android

[Documentation]: https://kankoda.github.io/Langlot/
[Getting-Started]: https://kankoda.github.io/Langlot/documentation/langlot/getting-started-article
[LicenseStore]: https://kankoda.gumroad.com/l/langlot
