import Foundation
import Ignite

struct Version {
    let versionNumber: String
    let badgeTitle: String
    let english: [Feature]
    let deutsch: [Feature]
}

struct Changelog: StaticPage {
    var title = "What's New"
    var path = "/changelog"
    var layout = AppLayout()

    // Newest first. Keep in step with `WhatsNew.releases` in the app.
    let versions: [Version] = [
        Version(versionNumber: "1.0", badgeTitle: "Initial Release", english: [
            Feature(title: "Welcome to LangSnips", description: "LangSnips shows you everyday words and phrases in other languages.", icon: "stars"),
            Feature(title: "A new word every day", description: "The widget shows a word or phrase in one of your languages. Guess its meaning, then tap play to reveal it.", icon: "window"),
            Feature(title: "Your own vocabulary", description: "A few words are already there. Add your own, and LangSnips translates them into every language you choose.", icon: "book-fill"),
            Feature(title: "Your languages", description: "Choose as many languages as you like, and which of them the widget asks you.", icon: "globe"),
            Feature(title: "Read and listen", description: "See the translations and have them read aloud, in the app and in the widget.", icon: "volume-up-fill"),
            Feature(title: "Translated on your device", description: "Your words are translated right on your device. You don't need an account.", icon: "lock-fill"),
            Feature(title: "On all your devices", description: "iCloud keeps your words and languages the same on your iPhone and iPad.", icon: "cloud-fill"),
        ], deutsch: [
            Feature(title: "Willkommen bei LangSnips", description: "LangSnips zeigt dir Wörter und Sätze aus dem Alltag in anderen Sprachen.", icon: "stars"),
            Feature(title: "Jeden Tag ein neues Wort", description: "Das Widget zeigt dir ein Wort oder einen Satz in einer deiner Sprachen. Errate die Bedeutung und tippe auf die Wiedergabetaste, um sie aufzudecken.", icon: "window"),
            Feature(title: "Dein eigener Wortschatz", description: "Ein paar Wörter für den Anfang sind schon da. Ergänze deine eigenen, und LangSnips übersetzt sie in alle Sprachen, die du auswählst.", icon: "book-fill"),
            Feature(title: "Deine Sprachen", description: "Wähle so viele Sprachen, wie du möchtest, und welche davon das Widget abfragt.", icon: "globe"),
            Feature(title: "Lesen und anhören", description: "Sieh dir die Übersetzungen an und lass sie dir vorlesen, in der App und im Widget.", icon: "volume-up-fill"),
            Feature(title: "Übersetzt auf deinem Gerät", description: "Deine Wörter werden direkt auf deinem Gerät übersetzt. Ein Konto brauchst du nicht.", icon: "lock-fill"),
            Feature(title: "Auf allen deinen Geräten", description: "iCloud hält deine Wörter und Sprachen auf iPhone und iPad gleich.", icon: "cloud-fill"),
        ]),
    ]

    var body: some HTML {
        Section {
            Text("What's New")
                .font(.title1)
                .foregroundStyle(AppInfo.accent)
                .margin(.top, 30)

            Divider()
                .margin(.vertical, 30)

            ForEach(versions) { version in
                Text("Version \(version.versionNumber)")
                    .font(.title2)
                    .foregroundStyle(AppInfo.accent)

                if version.badgeTitle != "" {
                    Badge(version.badgeTitle)
                        .role(.info)
                        .margin(.bottom, 20)
                }

                Grid(alignment: .top, spacing: .large) {
                    FeatureList(language: "english", features: version.english)
                        .width(6)
                    FeatureList(language: "deutsch", features: version.deutsch)
                        .width(6)
                }
                .margin(.bottom, 30)
            }
        }
        .background("#000000")
        .padding(.top, 100)
        .padding(.bottom, 60)
        .padding(.horizontal, 40)
    }
}

private struct FeatureList: HTML {
    let language: String
    let features: [Feature]

    var body: some HTML {
        VStack(alignment: .leading, spacing: 24) {
            Text(language)
                .font(.title3)
                .foregroundStyle(.light)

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
            }
        }
    }
}
