// swiftlint:disable all
// Generated using SwiftGen — https://github.com/SwiftGen/SwiftGen

import Foundation

// swiftlint:disable superfluous_disable_command file_length implicit_return prefer_self_in_static_references

// MARK: - Strings

// swiftlint:disable explicit_type_interface function_parameter_count identifier_name line_length
// swiftlint:disable nesting type_body_length type_name vertical_whitespace_opening_braces
internal enum L10n {
  internal enum Action {
    /// Load from cache
    internal static let loadFromCache = L10n.tr("Localizable", "action.loadFromCache", fallback: "Load from cache")
    /// Load from network
    internal static let loadFromNetwork = L10n.tr("Localizable", "action.loadFromNetwork", fallback: "Load from network")
  }
  internal enum Common {
    /// Loading…
    internal static let loading = L10n.tr("Localizable", "common.loading", fallback: "Loading…")
  }
  internal enum Feed {
    /// Feed (Flux)
    internal static let title = L10n.tr("Localizable", "feed.title", fallback: "Feed (Flux)")
    internal enum Cache {
      /// The cache is empty. Load the feed from the network first.
      internal static let empty = L10n.tr("Localizable", "feed.cache.empty", fallback: "The cache is empty. Load the feed from the network first.")
    }
    internal enum Section {
      /// Plural format key: "%#@count@"
      internal static func fromCache(_ p1: Int) -> String {
        return L10n.tr("Localizable", "feed.section.fromCache", p1, fallback: "Plural format key: \"%#@count@\"")
      }
      /// Plural format key: "%#@count@"
      internal static func fromNetwork(_ p1: Int) -> String {
        return L10n.tr("Localizable", "feed.section.fromNetwork", p1, fallback: "Plural format key: \"%#@count@\"")
      }
    }
    internal enum Session {
      /// Plural format key: "%#@count@"
      internal static func refreshCount(_ p1: Int) -> String {
        return L10n.tr("Localizable", "feed.session.refreshCount", p1, fallback: "Plural format key: \"%#@count@\"")
      }
    }
  }
  internal enum Formats {
    /// Currency
    internal static let currency = L10n.tr("Localizable", "formats.currency", fallback: "Currency")
    /// Date
    internal static let date = L10n.tr("Localizable", "formats.date", fallback: "Date")
    /// Distance
    internal static let distance = L10n.tr("Localizable", "formats.distance", fallback: "Distance")
    /// Current language
    internal static let language = L10n.tr("Localizable", "formats.language", fallback: "Current language")
    /// The interface language follows the device settings or the Xcode scheme (Edit Scheme → App Language).
    internal static let languageFooter = L10n.tr("Localizable", "formats.languageFooter", fallback: "The interface language follows the device settings or the Xcode scheme (Edit Scheme → App Language).")
    /// Language
    internal static let languageSection = L10n.tr("Localizable", "formats.languageSection", fallback: "Language")
    /// Values are formatted using the current locale’s rules: separators, currency and units of measurement.
    internal static let localeFooter = L10n.tr("Localizable", "formats.localeFooter", fallback: "Values are formatted using the current locale’s rules: separators, currency and units of measurement.")
    /// Number
    internal static let number = L10n.tr("Localizable", "formats.number", fallback: "Number")
    /// Regional formats
    internal static let section = L10n.tr("Localizable", "formats.section", fallback: "Regional formats")
    /// Formats
    internal static let title = L10n.tr("Localizable", "formats.title", fallback: "Formats")
  }
  internal enum Status {
    internal enum Failed {
      /// Something went wrong
      internal static let title = L10n.tr("Localizable", "status.failed.title", fallback: "Something went wrong")
    }
  }
  internal enum Tab {
    /// Feed
    internal static let feed = L10n.tr("Localizable", "tab.feed", fallback: "Feed")
    /// Formats
    internal static let formats = L10n.tr("Localizable", "tab.formats", fallback: "Formats")
    /// Users
    internal static let users = L10n.tr("Localizable", "tab.users", fallback: "Users")
  }
  internal enum Users {
    /// Users (MVVM)
    internal static let title = L10n.tr("Localizable", "users.title", fallback: "Users (MVVM)")
    internal enum Cache {
      /// The cache is empty. Load from the network first.
      internal static let empty = L10n.tr("Localizable", "users.cache.empty", fallback: "The cache is empty. Load from the network first.")
    }
    internal enum Section {
      /// Users
      internal static let `default` = L10n.tr("Localizable", "users.section.default", fallback: "Users")
      /// Plural format key: "%#@count@"
      internal static func fromCache(_ p1: Int) -> String {
        return L10n.tr("Localizable", "users.section.fromCache", p1, fallback: "Plural format key: \"%#@count@\"")
      }
      /// Plural format key: "%#@count@"
      internal static func fromNetwork(_ p1: Int) -> String {
        return L10n.tr("Localizable", "users.section.fromNetwork", p1, fallback: "Plural format key: \"%#@count@\"")
      }
    }
  }
}
// swiftlint:enable explicit_type_interface function_parameter_count identifier_name line_length
// swiftlint:enable nesting type_body_length type_name vertical_whitespace_opening_braces

// MARK: - Implementation Details

extension L10n {
  private static func tr(_ table: String, _ key: String, _ args: CVarArg..., fallback value: String) -> String {
    let format = BundleToken.bundle.localizedString(forKey: key, value: value, table: table)
    return String(format: format, locale: Locale.current, arguments: args)
  }
}

// swiftlint:disable convenience_type
private final class BundleToken {
  static let bundle: Bundle = {
    #if SWIFT_PACKAGE
    return Bundle.module
    #else
    return Bundle(for: BundleToken.self)
    #endif
  }()
}
// swiftlint:enable convenience_type
