import PDF_Rendering

extension ISO.`32000`.HTML {

    public enum Render {}
}

extension ISO.`32000`.HTML {

    static func prepareContext(
        configuration: ISO.`32000`.HTML.Configuration
    ) -> ISO.`32000`.HTML.Context {
        var pdfContext = ISO.`32000`.Context(
            mediaBox: configuration.mediaBox,
            margins: configuration.margins
        )
        pdfContext.style.font = configuration.defaultFont
        pdfContext.style.fontSize = configuration.defaultFontSize
        pdfContext.style.color = configuration.defaultColor
        pdfContext.style.lineHeight = Scale::Scale(
            configuration.resolveLineHeight(
                for: configuration.defaultFont,
                fontSize: configuration.defaultFontSize
            )
        )
        return Self.Context(pdf: pdfContext, configuration: configuration)
    }

    static func finalizeRendering(
        context: inout ISO.`32000`.HTML.Context
    ) throws(ISO.`32000`.Context.Text.Error) -> ISO.`32000`.HTML.Render.Result {
        context.pdf.flush.inline()

        return ISO.`32000`.HTML.Render.Result(
            pages: try resolvedPages(context: context),
            headings: context.section.headings,
            namedDestinations: context.link.destinations
        )
    }
}

extension ISO.`32000`.HTML {

    static func resolvedPages(
        context: ISO.`32000`.HTML.Context
    ) throws(ISO.`32000`.Context.Text.Error) -> [ISO.`32000`.Page] {
        try context.check()
        return ISO.`32000`.Context.resolveInternalLinks(
            pages: context.pdf.pages,
            pendingLinks: context.pdf.link.pending,
            namedDestinations: context.link.destinations.mapValues { dest in
                (pageNumber: dest.pageNumber, yPosition: dest.yPosition)
            }
        )
    }
}

extension ISO.`32000`.HTML.Render {

    public struct Result: Sendable {

        public let pages: [ISO.`32000`.Page]

        public let headings: [ISO.`32000`.HTML.Context.Section.HeadingEntry]

        public let namedDestinations: [String: ISO.`32000`.HTML.Context.Link.Destination]
    }
}
