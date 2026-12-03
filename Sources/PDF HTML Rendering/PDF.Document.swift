import HTML_Rendering_Core
import ISO_32000
import PDF_Rendering

extension ISO.`32000`.Document {

    public init<H: HTML_Rendering_Core::WHATWG.HTML.View>(
        info: ISO.`32000`.Document.Info? = nil,
        configuration: ISO.`32000`.HTML.Configuration = .init(),
        generateOutline: Bool = false,
        @HTML_Rendering_Core::WHATWG.HTML.Builder _ html: () -> H
    ) throws(ISO.`32000`.Context.Text.Error) {

        let viewer = ISO.`32000`.Viewer(
            hideToolbar: configuration.viewer.hideToolbar,
            hideMenubar: configuration.viewer.hideMenubar,
            hideWindowUI: configuration.viewer.hideWindowUI,
            fitWindow: configuration.viewer.fitWindow,
            centerWindow: configuration.viewer.centerWindow,
            displayDocTitle: configuration.viewer.displayDocTitle,
            nonFullScreenPageMode: configuration.viewer.nonFullScreenPageMode,
            direction: configuration.viewer.direction,
            view: .init(
                area: configuration.viewer.view.area,
                clip: configuration.viewer.view.clip
            ),
            print: .init(
                area: configuration.viewer.print.area,
                clip: configuration.viewer.print.clip,
                scaling: configuration.viewer.print.scaling
            )
        )

        let viewerOrNil: ISO.`32000`.Viewer? =
            configuration.viewer == .init()
            ? nil
            : viewer

        if generateOutline {

            let result = try ISO.`32000`.HTML.render(
                configuration: configuration,
                html: html
            )

            let outline = ISO.`32000`.Outline.build(
                from: result.headings.map { heading in
                    (
                        level: heading.level,
                        title: heading.text,
                        pageIndex: heading.pageNumber - 1,
                        yPosition: heading.yPosition
                    )
                },
                openToLevel: configuration.outline.openToLevel,
                color: configuration.outline.color,
                flags: configuration.outline.flags
            )

            self.init(
                info: info,
                pages: result.pages,
                outline: outline.isEmpty ? nil : outline,
                viewer: viewerOrNil
            )
        } else {

            let pages = try ISO.`32000`.HTML.pages(
                configuration: configuration,
                content: html
            )

            self.init(
                info: info,
                pages: pages,
                viewer: viewerOrNil
            )
        }
    }
}
