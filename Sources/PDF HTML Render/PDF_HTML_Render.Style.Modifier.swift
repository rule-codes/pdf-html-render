import PDF_Render

extension PDF_HTML_Render.Style {

    protocol Modifier {

        func apply(to context: inout PDF.Render, configuration: PDF_HTML_Render.Configuration)
    }
}
