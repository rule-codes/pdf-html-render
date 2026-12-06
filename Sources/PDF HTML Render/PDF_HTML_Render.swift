import HTML_Render
import Ownership
import PDF_Render
import Renderer
import Renderer_Document

/// Renders HTML views, styled with CSS, into ISO 32000 (PDF) pages.
public enum PDF_HTML_Render {}

extension PDF_HTML_Render {

    public static func render<H: Renderer::Renderer.Document.View>(
        configuration: PDF_HTML_Render.Configuration = .init(),
        @WHATWG.HTML.Builder html: () -> H
    ) throws(PDF.Render.Text.Error) -> PDF_HTML_Render.Result {
        let state = Ownership.Mutable(prepareContext(configuration: configuration))
        var renderCtx = Renderer::Renderer.Document.Context.pdfHTML(state: state)
        renderCtx.render(html())
        return try finalizeRendering(context: &state.value)
    }
}

extension PDF_HTML_Render {

    public static func pages<
        Content: Renderer::Renderer.Document.View,
        Header: Renderer::Renderer.Document.View,
        Footer: Renderer::Renderer.Document.View
    >(
        configuration: PDF_HTML_Render.Configuration = .init(),
        @WHATWG.HTML.Builder content: () -> Content,
        @WHATWG.HTML.Builder header: @escaping (Page.Info) -> Header = { _ in
            Renderer::Renderer.Document.Empty()
        },
        @WHATWG.HTML.Builder footer: @escaping (Page.Info) -> Footer = { _ in
            Renderer::Renderer.Document.Empty()
        }
    ) throws(PDF.Render.Text.Error) -> [ISO.`32000`.Page] {

        let adjustedMargins = ISO.`32000`.UserSpace.Insets(
            top: configuration.margins.top + configuration.header.height.underlying,
            leading: configuration.margins.leading,
            bottom: configuration.margins.bottom + configuration.footer.height.underlying,
            trailing: configuration.margins.trailing
        )

        var pass1Config = configuration
        pass1Config.margins = adjustedMargins

        let pass1State = Ownership.Mutable(prepareContext(configuration: pass1Config))
        let contentView = content()
        var pass1RenderCtx = Renderer::Renderer.Document.Context.pdfHTML(state: pass1State)
        pass1RenderCtx.render(contentView)

        pass1State.value.pdf.flush.inline()

        let contentPages = try resolvedPages(context: pass1State.value)
        let totalPages = contentPages.count
        let pageSectionTitles = pass1State.value.section.pageTitles

        var finalPages: [ISO.`32000`.Page] = []
        finalPages.reserveCapacity(totalPages)

        for pageNumber in 1...totalPages {
            let pageInfo = Page.Info(
                number: pageNumber,
                count: totalPages,
                section: pageSectionTitles[pageNumber],
                title: configuration.title,
                date: configuration.date
            )

            var headerContext = PDF.Render(
                paper: configuration.paper,
                margins: ISO.`32000`.UserSpace.Insets(
                    top: configuration.margins.top,
                    leading: configuration.margins.leading,
                    bottom: configuration.paper.height.underlying - configuration.margins.top
                        - configuration.header.height.underlying,
                    trailing: configuration.margins.trailing
                )
            )
            headerContext.style = pass1State.value.pdf.style

            let headerState = Ownership.Mutable(
                Self.Context(pdf: headerContext, configuration: configuration)
            )
            var headerRenderCtx = Renderer::Renderer.Document.Context.pdfHTML(state: headerState)
            headerRenderCtx.render(header(pageInfo))
            headerState.value.pdf.flush.inline()
            try headerState.value.check()

            var footerContext = PDF.Render(
                paper: configuration.paper,
                margins: ISO.`32000`.UserSpace.Insets(
                    top: configuration.paper.height.underlying - configuration.margins.bottom
                        - configuration.footer.height.underlying,
                    leading: configuration.margins.leading,
                    bottom: configuration.margins.bottom,
                    trailing: configuration.margins.trailing
                )
            )
            footerContext.style = pass1State.value.pdf.style

            let footerState = Ownership.Mutable(
                Self.Context(pdf: footerContext, configuration: configuration)
            )
            var footerRenderCtx = Renderer::Renderer.Document.Context.pdfHTML(state: footerState)
            footerRenderCtx.render(footer(pageInfo))
            footerState.value.pdf.flush.inline()
            try footerState.value.check()

            let contentPage = contentPages[pageNumber - 1]

            var mergedContents: [ISO.`32000`.Content.Stream] = []
            if let headerPage = headerState.value.pdf.pages.first {
                mergedContents.append(contentsOf: headerPage.contents)
            }
            mergedContents.append(contentsOf: contentPage.contents)
            if let footerPage = footerState.value.pdf.pages.first {
                mergedContents.append(contentsOf: footerPage.contents)
            }

            var mergedResources = contentPage.resources
            if let headerPage = headerState.value.pdf.pages.first {
                for (name, font) in headerPage.resources.fonts {
                    mergedResources.fonts[name] = font
                }
            }
            if let footerPage = footerState.value.pdf.pages.first {
                for (name, font) in footerPage.resources.fonts {
                    mergedResources.fonts[name] = font
                }
            }

            let mergedPage = ISO.`32000`.Page(
                mediaBox: contentPage.mediaBox,
                contents: mergedContents,
                resources: mergedResources,
                annotations: contentPage.annotations
            )

            finalPages.append(mergedPage)
        }

        return finalPages
    }
}

extension PDF_HTML_Render {

    static func prepareContext(
        configuration: PDF_HTML_Render.Configuration
    ) -> PDF_HTML_Render.Context {
        var pdfContext = PDF.Render(
            paper: configuration.paper,
            margins: configuration.margins
        )
        pdfContext.style.font = configuration.text.font
        pdfContext.style.size = configuration.text.size
        pdfContext.style.color = configuration.text.color
        pdfContext.style.leading = Scale::Scale(
            configuration.resolveLineHeight(
                for: configuration.text.font,
                fontSize: configuration.text.size
            )
        )
        return Self.Context(pdf: pdfContext, configuration: configuration)
    }

    static func finalizeRendering(
        context: inout PDF_HTML_Render.Context
    ) throws(PDF.Render.Text.Error) -> PDF_HTML_Render.Result {
        context.pdf.flush.inline()

        return PDF_HTML_Render.Result(
            pages: try resolvedPages(context: context),
            headings: context.section.headings,
            destinations: context.link.destinations
        )
    }
}

extension PDF_HTML_Render {

    static func resolvedPages(
        context: PDF_HTML_Render.Context
    ) throws(PDF.Render.Text.Error) -> [ISO.`32000`.Page] {
        try context.check()
        return PDF.Render.resolve(
            pages: context.pdf.pages,
            pending: context.pdf.link.pending,
            destinations: context.link.destinations.mapValues { destination in
                (pageNumber: destination.page, yPosition: destination.y)
            }
        )
    }
}
