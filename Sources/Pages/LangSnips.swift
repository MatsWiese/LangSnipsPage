import Foundation
import Ignite

struct Feature {
    let title: String
    let description: String
    let icon: String
}

struct LangSnips: StaticPage {
    var title = AppInfo.name
    var description = AppInfo.tagline
    var layout = AppLayout(logoTarget: "https://matswiese.app", logoText: "MatsWiese.app")

    let features: [Feature] = [
        Feature(title: "Your own vocabulary",  description: "A few everyday words are already there. Add your own, and LangSnips translates them into every language you choose.", icon: "journal-plus"),
        Feature(title: "Many languages at once", description: "Pick one language or several, and compare how they say the same thing.", icon: "globe"),
        Feature(title: "Read and listen",      description: "See the translations and have them read aloud, in the app and in the widget.", icon: "volume-up-fill"),
        Feature(title: "Translated on your device", description: "Your words are translated by iOS itself. Once a language is downloaded, it works offline.", icon: "phone-fill"),
        Feature(title: "In sync with iCloud",  description: "Your vocabulary and languages are the same on your iPhone and iPad.", icon: "cloud-check-fill"),
        Feature(title: "Made for everyone",    description: "Supports VoiceOver, large text, Reduce Motion and strong contrast. In English, German, Spanish and French.", icon: "universal-access"),
    ]

    /// Put a picture at `Assets/images/headerimage.jpg` and the hero uses it, darkened so
    /// the text stays readable. Without the file the hero shows a gradient.
    var heroBackground: String {
        let image = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()   // Pages
            .deletingLastPathComponent()   // Sources
            .deletingLastPathComponent()
            .appendingPathComponent("Assets/images/headerimage.jpg")
        guard FileManager.default.fileExists(atPath: image.path) else {
            return "linear-gradient(160deg,#0b5a70 0%,#3b2358 60%,#16161a 100%)"
        }
        return "linear-gradient(rgba(20,20,28,0.6),rgba(20,20,28,0.6)),url('/images/headerimage.jpg')"
    }

    var body: some HTML {
        // Hero: iPhone mockup + app info
        Section {
            Grid(spacing: .medium) {
                VStack(alignment: .center) {
                    ZStack {
                        Image(decorative: "/images/iphoneFrame black.png")
                            .resizable()
                            .frame(height: 520)
                        Image("/images/screenshotLangSnips.png", description: "LangSnips shows Good morning with its German, Spanish, French and Italian translations")
                            .resizable()
                            .frame(height: 500)
                            .style(.borderRadius, "22px")
                            .padding(.top, 4)
                    }
                }
                .width(5)
                .padding(.top, 20)

                VStack(alignment: .leading, spacing: 0) {
                    HStack(alignment: .center, spacing: 20) {
                        Image(decorative: "/images/appiconLangSnips.png")
                            .frame(width: 80, height: 80)
                            .style(.borderRadius, "18px")
                        VStack(alignment: .leading, spacing: 4) {
                            Text(AppInfo.name)
                                .font(.title3)
                                .foregroundStyle(AppInfo.accent)
                            Text("Everyday words for iPhone and iPad")
                                .foregroundStyle(.light)
                        }
                    }
                    Text(AppInfo.tagline)
                        .font(.lead)
                        .fontWeight(.bold)
                        .foregroundStyle(.light)
                        .margin(.top, 30)

                    if AppInfo.appStoreURL != "" {
                        Link(target: AppInfo.appStoreURL) {
                            Image("/images/appstore.png", description: "Download on the App Store")
                                .frame(height: 60)
                        }
                        .margin(.top, 30)
                    }

                    if AppInfo.appStoreURL == "" {
                        Badge("Coming soon to the App Store")
                            .role(.warning)
                            .margin(.top, 30)
                    }

                    Text("Free. No account, no ads, no tracking.")
                        .foregroundStyle(.light)
                        .margin(.top, 20)
                }
                .width(7)
                .padding(.top, 60)
                .padding(.horizontal, 20)
            }
        }
        .style(.backgroundImage, heroBackground)
        .style(.backgroundSize, "cover")
        .style(.backgroundPosition, "center")
        .style(.borderRadius, "0 0 40px 40px")
        .style(.overflowX, "clip")
        .padding(.top, 80)
        .padding(.bottom, 60)

        // The widget, to try out
        Section {
            Grid(spacing: .large) {
                VStack(alignment: .leading, spacing: 10) {
                    Text("Guess the word of the day")
                        .font(.title3)
                        .foregroundStyle(AppInfo.accent)
                    Text("The widget shows you one word in one of your languages. Do you know what it means? Tap play to reveal the meaning and hear the translations, without opening the app.")
                        .foregroundStyle(.light)
                    Text("Try it with this example. On your iPhone it is read aloud too.")
                        .foregroundStyle(AppInfo.muted)
                }
                .width(6)

                Include("widget.html")
                    .width(6)
            }
        }
        .background("#000000")
        .padding(.top, 60)
        .padding(.bottom, 20)
        .padding(.horizontal, 40)

        // Features grid
        Section {
            Grid(alignment: .top, spacing: .large) {
                ForEach(features) { feature in
                    HStack(alignment: .top, spacing: 16) {
                        Image(systemName: feature.icon, description: "")
                            .font(.title3)
                            .foregroundStyle(AppInfo.accent)
                        VStack(alignment: .leading, spacing: 4) {
                            Text(feature.title)
                                .font(.title5)
                                .foregroundStyle(AppInfo.accent)
                            Text(feature.description)
                                .foregroundStyle(.light)
                        }
                    }
                    .width(4)
                }
            }
            .columns(3)
        }
        .background("#000000")
        .padding(.vertical, 40)
        .padding(.horizontal, 40)

        // This page is the support URL in App Store Connect, so the address has to stay readable here.
        Section {
            Text("Questions or feedback?")
                .font(.title3)
                .foregroundStyle(AppInfo.accent)
            PageText("Found a bug, miss something or need help? Write to me: [\(AppInfo.supportEmailText)](mailto:\(AppInfo.supportEmail))")
        }
        .background("#000000")
        .padding(.vertical, 20)
        .padding(.horizontal, 40)

        Section {
            Text("Requires iOS 18.1 or iPadOS 18.1 or later. Languages are downloaded from Apple the first time you use them.")
                .foregroundStyle(AppInfo.muted)
        }
        .background("#000000")
        .padding(.bottom, 20)
        .padding(.horizontal, 40)
    }
}
