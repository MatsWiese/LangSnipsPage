import Foundation
import Ignite

struct PrivacyPolicy: StaticPage {
    var title = "Privacy Policy"
    var path = "/privacypolicy"
    var layout = AppLayout()

    var body: some HTML {
        Section {
            Text("Privacy Policy")
                .font(.title1)
                .foregroundStyle(AppInfo.accent)
                .margin(.top, 30)

            english

            Divider()
                .margin(.vertical, 40)

            deutsch
        }
        .background("#000000")
        .padding(.top, 100)
        .padding(.bottom, 60)
        .padding(.horizontal, 40)
    }

    @HTMLBuilder var english: some HTML {
        Text("english")
            .font(.title3)
            .foregroundStyle(.light)
            .margin(.top, 30)

        PageText("This Privacy Policy describes which data the app 'LangSnips' and this website process, and what for.")
        PageHeading("Privacy Policy")
        Emphasis("last updated: January 1st, 2027")
            .foregroundStyle(AppInfo.muted)

        PageSubheading("In short")
        PageText("I don't collect any data about you through the app. LangSnips has no account, no ads, no analytics and no server of its own. Your words stay on your devices and in your own iCloud.")

        PageSubheading("Who is responsible")
        PageText("Frederik Wiesmann (Mats Wiese), Kirchweg 1, 79713 Bad Säckingen, Germany. Email: [\(AppInfo.supportEmailText)](mailto:\(AppInfo.supportEmail))")

        PageSubheading("Data that stays on your device")
        PageText("The app stores your vocabulary, your languages, your widget settings and the finished translations on your device, in a storage area that only the app and its widget share. If you use iCloud Backup or back up your device to a computer, this data can be part of that backup.")

        PageSubheading("Translation and speech")
        PageText("Your words are translated by Apple's Translation framework, using language models on your device. If a language is missing, iOS asks you whether to download it from Apple. The translations are read aloud by the voices built into iOS. I receive neither your words nor the translations.")

        PageSubheading("Your own iCloud")
        PageText("If you are signed in to iCloud, LangSnips keeps the following the same on all your devices: your words, the language you write in, the languages you selected and which of them the widget asks you, each with the time of the last change. For this the app uses Apple's iCloud key-value storage, which belongs to your Apple Account. I cannot read this data.")
        PageText("When you delete a word, a note that it was deleted stays in your iCloud, containing the word and the time, so that another device doesn't bring it back. The data in your iCloud is kept when you delete the app, and is there again when you reinstall it.")
        PageText("You can switch the sync off in iOS Settings: tap your name, then iCloud, then See All next to Saved to iCloud, and switch LangSnips off. Your words then stay on the device only. How Apple handles iCloud data is described in Apple's privacy policy: [https://www.apple.com/legal/privacy/](https://www.apple.com/legal/privacy/)")

        PageSubheading("Crash reports and usage statistics from Apple")
        PageText("If you agreed in iOS Settings to share analytics with app developers, Apple can send me crash reports and usage statistics for the app. They don't tell me who you are. You can change this at any time in iOS Settings under Privacy & Security, Analytics & Improvements.")

        PageSubheading("Contact")
        PageText("If you write me an email, I use your address and your message only to answer you. They are not passed on to anyone, and I delete them when they are no longer needed.")

        PageSubheading("This website")
        PageText("This website is hosted on GitHub Pages. When you open it, GitHub, Inc. (USA) processes your IP address and technical request data to deliver the pages, and stores the IP address for security purposes. The site sets no cookies, uses no analytics and loads no content from other providers. More in GitHub's privacy statement: [https://docs.github.com/en/site-policy/privacy-policies/github-general-privacy-statement](https://docs.github.com/en/site-policy/privacy-policies/github-general-privacy-statement)")

        PageSubheading("Legal basis and your rights")
        PageText("Emails are processed to answer your request (Art. 6 (1) (b) or (f) GDPR), and website access data to provide the website securely (Art. 6 (1) (f) GDPR). You have the right to access, correction, deletion, restriction, data portability and objection, and the right to complain to a data protection authority. You can see, change and delete your words in the app yourself at any time.")

        PageSubheading("Changes to this Privacy Policy")
        PageText("This policy may be updated to reflect changes in the app, in technology or in legal requirements. Changes will be listed in section \"last updated\" on top of this page.")
    }

    @HTMLBuilder var deutsch: some HTML {
        Text("deutsch")
            .font(.title3)
            .foregroundStyle(.light)
            .margin(.top, 30)

        PageText("Diese Datenschutzerklärung beschreibt, welche Daten die App \"LangSnips\" und diese Website verarbeiten und wofür.")
        PageHeading("Datenschutzerklärung")
        Emphasis("zuletzt aktualisiert: 1. Januar 2027")
            .foregroundStyle(AppInfo.muted)

        PageSubheading("Kurz gesagt")
        PageText("Ich erhebe über die App keine Daten über dich. LangSnips hat kein Benutzerkonto, keine Werbung, keine Analyse-Dienste und keinen eigenen Server. Deine Wörter bleiben auf deinen Geräten und in deiner eigenen iCloud.")

        PageSubheading("Verantwortlicher")
        PageText("Frederik Wiesmann (Mats Wiese), Kirchweg 1, 79713 Bad Säckingen, Deutschland. E-Mail: [\(AppInfo.supportEmailText)](mailto:\(AppInfo.supportEmail))")

        PageSubheading("Daten, die auf deinem Gerät bleiben")
        PageText("Die App speichert deinen Wortschatz, deine Sprachen, deine Widget-Einstellungen und die fertigen Übersetzungen auf deinem Gerät, in einem Speicherbereich, den sich nur die App und ihr Widget teilen. Wenn du iCloud-Backup nutzt oder dein Gerät auf einem Computer sicherst, können diese Daten Teil der Sicherung sein.")

        PageSubheading("Übersetzung und Sprachausgabe")
        PageText("Deine Wörter werden von Apples Übersetzungsfunktion (Translation Framework) mit Sprachmodellen auf deinem Gerät übersetzt. Fehlt eine Sprache, fragt dich iOS, ob sie von Apple geladen werden soll. Vorgelesen werden die Übersetzungen von den Stimmen, die in iOS enthalten sind. Ich erhalte weder deine Wörter noch die Übersetzungen.")

        PageSubheading("Deine eigene iCloud")
        PageText("Wenn du bei iCloud angemeldet bist, hält LangSnips Folgendes auf all deinen Geräten gleich: deine Wörter, deine Ausgangssprache, deine ausgewählten Zielsprachen und welche davon das Widget abfragt, jeweils mit dem Zeitpunkt der letzten Änderung. Dafür nutzt die App Apples iCloud-Schlüsselwertspeicher, der zu deinem Apple Account gehört. Auf diese Daten habe ich keinen Zugriff.")
        PageText("Löschst du ein Wort, bleibt in deiner iCloud ein Löschvermerk mit dem Wort und dem Zeitpunkt, damit ein anderes Gerät es nicht zurückbringt. Die Daten in deiner iCloud bleiben erhalten, wenn du die App löschst, und sind nach einer erneuten Installation wieder da.")
        PageText("Du kannst den Abgleich in den iOS-Einstellungen abschalten: Tippe auf deinen Namen, dann auf iCloud, dann neben „In iCloud gespeichert“ auf „Alle anzeigen“ und schalte LangSnips aus. Deine Wörter bleiben dann nur auf dem Gerät. Wie Apple mit iCloud-Daten umgeht, steht in Apples Datenschutzrichtlinie: [https://www.apple.com/de/legal/privacy/](https://www.apple.com/de/legal/privacy/)")

        PageSubheading("Absturzberichte und Nutzungsstatistiken von Apple")
        PageText("Wenn du in den iOS-Einstellungen zugestimmt hast, Analysedaten mit App-Entwicklern zu teilen, kann Apple mir Absturzberichte und Nutzungsstatistiken zur App bereitstellen. Wer du bist, erfahre ich daraus nicht. Du kannst das jederzeit in den iOS-Einstellungen unter „Datenschutz & Sicherheit“, „Analyse & Verbesserungen“ ändern.")

        PageSubheading("Kontakt")
        PageText("Wenn du mir eine E-Mail schreibst, verwende ich deine Adresse und deine Nachricht nur, um dir zu antworten. Ich gebe sie nicht weiter und lösche sie, wenn sie nicht mehr gebraucht werden.")

        PageSubheading("Diese Website")
        PageText("Diese Website wird bei GitHub Pages gehostet. Wenn du sie öffnest, verarbeitet GitHub, Inc. (USA) deine IP-Adresse und technische Anfragedaten, um die Seiten auszuliefern, und speichert die IP-Adresse aus Sicherheitsgründen. Die Seite setzt keine Cookies, nutzt keine Analyse-Dienste und lädt keine Inhalte von anderen Anbietern. Mehr dazu in GitHubs Datenschutzerklärung: [https://docs.github.com/en/site-policy/privacy-policies/github-general-privacy-statement](https://docs.github.com/en/site-policy/privacy-policies/github-general-privacy-statement)")

        PageSubheading("Rechtsgrundlage und deine Rechte")
        PageText("E-Mails werden verarbeitet, um deine Anfrage zu beantworten (Art. 6 Abs. 1 lit. b oder f DSGVO), Zugriffsdaten der Website, um sie sicher bereitzustellen (Art. 6 Abs. 1 lit. f DSGVO). Du hast das Recht auf Auskunft, Berichtigung, Löschung, Einschränkung, Datenübertragbarkeit und Widerspruch sowie das Recht, dich bei einer Datenschutz-Aufsichtsbehörde zu beschweren. Deine Wörter kannst du jederzeit selbst in der App ansehen, ändern und löschen.")

        PageSubheading("Änderungen dieser Datenschutzerklärung")
        PageText("Diese Erklärung kann angepasst werden, wenn sich die App, die Technik oder rechtliche Anforderungen ändern. Änderungen werden oben unter \"zuletzt aktualisiert\" vermerkt.")
    }
}
