import PDF_Rendering

extension PDF_HTML_Render.Style {

    protocol Modifier {

        func apply(to context: inout ISO.`32000`.Context, configuration: PDF_HTML_Render.Configuration)
    }
}
