extension PDF_HTML_Render.Context {

    struct Section: Sendable {

        var currentTitle: String?

        var pageTitles: [Int: String] = [:]

        var headings: [PDF_HTML_Render.Heading] = []

        var activeHeading: Pending?

        init() {}
    }
}

extension PDF_HTML_Render.Context.Section {
}
