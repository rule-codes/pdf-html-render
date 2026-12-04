import PDF_Render

extension W3C.CSS.Color.Property: PDF_HTML_Render.Style.Modifier {
    func apply(to context: inout PDF.Render, configuration: PDF_HTML_Render.Configuration) {
        switch self {
        case .color(let color):
            context.style.color = ISO.`32000`.Color(color) ?? context.style.color

        case .global:

            break
        }
    }
}
