extension PDF_HTML_Render.Context {

    struct Link: Sendable {

        // swift-linter:disable:next raw concept
        // REASON: a link's target as the document wrote it, an HTML href or a Markdown destination that may be relative or malformed, carried unparsed to where the PDF URI action is written; looked at RFC_3986.URI, whose parsing refuses such text and would silently drop the link.
        var currentURL: String?

        var currentInternalId: String?

        var destinations: [String: PDF_HTML_Render.Destination] = [:]

        var pending: [Pending] = []

        init() {}
    }
}
