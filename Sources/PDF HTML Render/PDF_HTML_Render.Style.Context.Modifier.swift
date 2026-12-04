import PDF_Rendering

extension PDF_HTML_Render.Style.Context {

    protocol Modifier {

        func apply(to context: inout PDF_HTML_Render.Context)
    }
}
