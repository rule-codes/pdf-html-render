import HTML_Rendering_Core
import ISO_32000
import PDF_Rendering

extension ISO.`32000`.Document {

    /// Renders `html` into a document, with an outline when `configuration.outline` asks for one.
    public init<H: HTML_Rendering_Core::WHATWG.HTML.View>(
        info: ISO.`32000`.Document.Info? = nil,
        configuration: PDF_HTML_Render.Configuration = .init(),
        @HTML_Rendering_Core::WHATWG.HTML.Builder _ html: () -> H
    ) throws(ISO.`32000`.Context.Text.Error) {
        let viewer: ISO.`32000`.Viewer? = configuration.viewer == .init() ? nil : configuration.viewer

        guard let outline = configuration.outline else {
            self.init(
                info: info,
                pages: try PDF_HTML_Render.pages(configuration: configuration, content: html),
                viewer: viewer
            )
            return
        }

        let result = try PDF_HTML_Render.render(configuration: configuration, html: html)
        let items = ISO.`32000`.Outline.build(
            from: result.headings.map { heading in
                (
                    level: heading.level,
                    title: heading.text,
                    pageIndex: heading.page - 1,
                    yPosition: heading.y
                )
            },
            openToLevel: Int(outline.expanded.rawValue),
            color: outline.color,
            flags: outline.flags
        )
        self.init(
            info: info,
            pages: result.pages,
            outline: items.isEmpty ? nil : items,
            viewer: viewer
        )
    }
}
