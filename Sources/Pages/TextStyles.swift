import Foundation
import Ignite

// The three text styles the support and privacy pages are made of.
// `PageText` takes Markdown, for links.

struct PageHeading: HTML {
    let text: String
    init(_ text: String) { self.text = text }

    var body: some HTML {
        Text(text)
            .font(.title2)
            .foregroundStyle(AppInfo.accent)
            .margin(.top, 30)
    }
}

struct PageSubheading: HTML {
    let text: String
    init(_ text: String) { self.text = text }

    var body: some HTML {
        Text(text)
            .font(.title3)
            .foregroundStyle(AppInfo.accent)
            .margin(.top, 30)
    }
}

struct PageText: HTML {
    let text: String
    init(_ text: String) { self.text = text }

    var body: some HTML {
        Text(markdown: text)
            .foregroundStyle(.light)
            .margin(.top, 10)
    }
}
