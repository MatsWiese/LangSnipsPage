import Foundation
import Ignite

@main
struct IgniteWebsite {
    static func main() async {
        var site = LangSnipsSite()

        do {
            try await site.publish()
        } catch {
            print(error.localizedDescription)
        }
    }
}

/// Everything that changes when the app ships lives here, so no page has to be
/// touched for a release. An empty string switches the matching element off.
enum AppInfo {
    static let name = "LangSnips"
    static let tagline = "A new word every day, in the languages you choose. Right on your Home Screen."

    /// App Store page, e.g. "https://apps.apple.com/app/id1234567890".
    /// Empty: the hero shows "Coming soon" instead of the App Store badge.
    static let appStoreURL = ""

    static let supportEmail = "langsnips@matswiese.app"

    /// The address as visible text. Only the mailto links use the real one.
    static let supportEmailText = supportEmail.replacingOccurrences(of: "@", with: "(at)")

    // Cyan is the app's accent in dark mode, yellow comes from the app icon.
    static let accent = "#3cd3fe"
    static let secondary = "#f5da1f"
    static let muted = "#8e8e93"
}

struct LangSnipsSite: Site {
    var name = AppInfo.name
    var url = URL(static: "https://langsnips.matswiese.app")
    var description: String? = AppInfo.tagline
    var builtInIconsEnabled = true
    var favicon = URL(string: "/images/appiconLangSnips.png")

    var author = "Mats Wiese"

    // The LangSnips app page is the root of this subdomain; the portfolio home
    // lives on the separate matswiese.app site.
    var homePage = LangSnips()
    var layout = AppLayout()

    @ElementBuilder<any StaticPage> var staticPages: [any StaticPage] {
        PrivacyPolicy()
        LegalNotice()
        Changelog()
    }
}
