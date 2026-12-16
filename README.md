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

Langlot suggests words, fixes typos, and can predict the next word before it's typed. It supports many languages and runs entirely on-device, which means that it's fast, works offline, and never sends text to a server.



## Installation

Langlot can be installed with the Swift Package Manager:

```
https://github.com/Kankoda/Langlot.git
```

This package requires a license to be used. You can sign up for a free or paid license from the [website][Website], then register it as described in the [getting-started guide][Getting-Started].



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



## Supported Platforms

Langlot supports iOS 17, macOS 15, tvOS 17, watchOS 10, and visionOS 1.

Langlot is also available for Android. See the [Android repository][Android] for more information.



## Languages

Langlot supports the following languages:

| Language               | Symbol                | Identifier | Language file |
|------------------------|-----------------------|------------|---------------|
| Croatian               | `.croatian`           | `hr`       | `hr`          |
| Czech                  | `.czech`              | `cs`       | `cs`          |
| Danish                 | `.danish`             | `da`       | `da`          |
| Dutch                  | `.dutch`              | `nl`       | `nl`          |
| English                | `.english`            | `en`       | `en_US`       |
| English (Australia)    | `.englishAustralia`   | `en_AU`    | `en_GB`       |
| English (Canada)       | `.englishCanada`      | `en_CA`    | `en_US`       |
| English (South Africa) | `.englishSouthAfrica` | `en_ZA`    | `en_GB`       |
| English (UK)           | `.englishGB`          | `en_GB`    | `en_GB`       |
| English (US)           | `.englishUS`          | `en_US`    | `en_US`       |
| Finnish                | `.finnish`            | `fi`       | `fi`          |
| French                 | `.french`             | `fr`       | `fr`          |
| German                 | `.german`             | `de`       | `de`          |
| Hungarian              | `.hungarian`          | `hu`       | `hu`          |
| Icelandic              | `.icelandic`          | `is`       | `is`          |
| Italian                | `.italian`            | `it`       | `it`          |
| Latvian                | `.latvian`            | `lv`       | `lv`          |
| Lithuanian             | `.lithuanian`         | `lt`       | `lt`          |
| Norwegian (Bokmål)     | `.norwegianBokmal`    | `nb`       | `nb`          |
| Polish                 | `.polish`             | `pl`       | `pl`          |
| Portuguese (Brazil)    | `.portugueseBR`       | `pt_BR`    | `pt_BR`       |
| Portuguese (Portugal)  | `.portuguesePT`       | `pt_PT`    | `pt_PT`       |
| Romanian               | `.romanian`           | `ro`       | `ro`          |
| Slovak                 | `.slovak`             | `sk`       | `sk`          |
| Slovenian              | `.slovenian`          | `sl`       | `sl`          |
| Spanish                | `.spanish`            | `es`       | `es`          |
| Swedish                | `.swedish`            | `sv`       | `sv`          |

Each language uses a language file with a dictionary and a language model. Some languages share a language file.



## Documentation

The [online documentation][Documentation] has a thorough getting-started guide, detailed feature articles, code samples, etc.



## Demo App

The Demo folder contains a demo app that lets you test Langlot on iOS and macOS.

Note that you must change the bundle ID and set up code signing to run the demo app on a physical device.  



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
