import Foundation
import Ignite

struct Support: StaticPage {
    var title = "Support"
    var path = "/support"
    var layout = AppLayout()

    var body: some HTML {
        Section {
            Text("Support")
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

        PageText("Do you have a question, found a bug or miss something? Write to me: [\(AppInfo.supportEmail)](mailto:\(AppInfo.supportEmail)). It helps if you mention your device and iOS version.")

        PageSubheading("How do I add the widget?")
        PageText("Touch and hold an empty spot on your Home Screen until the icons jiggle. Tap Edit (a paintbrush in newer iOS versions) in the top-left corner, then Add Widget, and search for LangSnips. Choose small or medium. The app shows these steps under Widget too.")

        PageSubheading("What does 'Language not downloaded' mean?")
        PageText("LangSnips translates on your device and needs each language there once. Tap the notice, then the download arrow in the window that iOS opens. The download continues in the background, even if you close the window.")

        PageSubheading("The widget asks me to open LangSnips. Why?")
        PageText("New words are translated when the app is open. Open LangSnips once after adding words or languages and wait until the translations appear.")

        PageSubheading("How do I choose which languages the widget asks me?")
        PageText("Open Languages. Every selected language has a small widget symbol. Tap it to switch the language on or off for the widget: in colour means it is asked, grey means it is not. After you reveal the word, the widget still reads all your selected languages aloud.")

        PageSubheading("How do I change or delete a word?")
        PageText("Open Vocabulary. Swipe a word to the right to edit it, or to the left to delete it. Tap a word to see its translations. The plus adds a new one.")

        PageSubheading("My words are missing on my other device")
        PageText("Both devices need the same Apple Account, and iCloud has to be switched on for LangSnips. New words are sent when you close Vocabulary or leave the app, so open LangSnips on the other device afterwards. It can take a few minutes until iCloud delivers them.")
    }

    @HTMLBuilder var deutsch: some HTML {
        Text("deutsch")
            .font(.title3)
            .foregroundStyle(.light)
            .margin(.top, 30)

        PageText("Hast du eine Frage, einen Fehler gefunden oder fehlt dir etwas? Schreib mir: [\(AppInfo.supportEmail)](mailto:\(AppInfo.supportEmail)). Es hilft, wenn du dein Gerät und deine iOS-Version nennst.")

        PageSubheading("Wie füge ich das Widget hinzu?")
        PageText("Halte auf dem Home-Bildschirm eine leere Stelle gedrückt, bis die Symbole wackeln. Tippe oben links auf „Bearbeiten“ (in neueren iOS-Versionen ein Pinsel), dann auf „Widget hinzufügen“, und suche nach LangSnips. Wähle klein oder mittel. Die App zeigt diese Schritte auch unter „Widget“.")

        PageSubheading("Was bedeutet „Sprache nicht geladen“?")
        PageText("LangSnips übersetzt auf deinem Gerät und braucht jede Sprache einmal dort. Tippe auf den Hinweis und dann auf den Download-Pfeil in dem Fenster, das iOS öffnet. Der Download läuft im Hintergrund weiter, auch wenn du das Fenster schließt.")

        PageSubheading("Warum soll ich LangSnips für das Widget öffnen?")
        PageText("Neue Wörter werden übersetzt, während die App geöffnet ist. Öffne LangSnips einmal, nachdem du Wörter oder Sprachen hinzugefügt hast, und warte, bis die Übersetzungen erscheinen.")

        PageSubheading("Wie wähle ich, welche Sprachen das Widget abfragt?")
        PageText("Öffne „Sprachen“. Jede ausgewählte Sprache hat ein kleines Widget-Symbol. Tippe darauf, um die Sprache für das Widget ein- oder auszuschalten: Farbig heißt, sie wird abgefragt, grau heißt, sie wird nicht abgefragt. Nach dem Aufdecken liest das Widget weiterhin alle ausgewählten Sprachen vor.")

        PageSubheading("Wie ändere oder lösche ich ein Wort?")
        PageText("Öffne „Wortschatz“. Wische ein Wort nach rechts, um es zu bearbeiten, oder nach links, um es zu löschen. Tippe auf ein Wort, um seine Übersetzungen zu sehen. Mit dem Plus fügst du ein neues hinzu.")

        PageSubheading("Meine Wörter fehlen auf meinem anderen Gerät")
        PageText("Beide Geräte brauchen denselben Apple Account, und iCloud muss für LangSnips eingeschaltet sein. Neue Wörter werden gesendet, wenn du „Wortschatz“ schließt oder die App verlässt. Öffne danach LangSnips auf dem anderen Gerät. Es kann ein paar Minuten dauern, bis iCloud sie überträgt.")
    }
}
