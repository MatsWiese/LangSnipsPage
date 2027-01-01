# LangSnipsPage

Website for the iOS app LangSnips, planned for https://langsnips.matswiese.app

Built with the [Ignite static site generator](https://github.com/twostraws/Ignite), same setup as `WhoopRacePage`.

- `Sources/Site.swift`: site definition and `AppInfo` (App Store link, support email, colours). An empty App Store link shows "Coming soon".
- `Sources/Pages/`: home page (`LangSnips.swift`), `PrivacyPolicy`, `LegalNotice`, `Changelog` (What's New, same texts as `WhatsNewView` in the app).
- `Includes/widget.html`: the example widget on the home page.
- `Assets/images/`: app icon, iPhone frame, screenshot. Add `headerimage.jpg` there (landscape, about 2400 x 1400) to replace the gradient at the top. `Assets/CNAME` sets the custom domain.

Build locally with `swift run` (output in `Build/`), preview with `ignite run --preview`.
A push to `main` builds and deploys to GitHub Pages (`.github/workflows/deploy.yml`).

App Store Connect needs two of these addresses, so keep the paths:
`/privacypolicy` (privacy policy URL) and the home page `/` (support URL, it shows the contact address).
