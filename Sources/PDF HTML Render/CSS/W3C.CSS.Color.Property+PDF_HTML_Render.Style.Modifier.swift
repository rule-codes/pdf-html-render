import PDF_Rendering

extension W3C.CSS.Color.Property: PDF_HTML_Render.Style.Modifier {
    func apply(to context: inout ISO.`32000`.Context, configuration: PDF_HTML_Render.Configuration) {
        switch self {
        case .color(let color):
            context.style.color = ISO.`32000`.Color(color) ?? context.style.color

        case .global:

            break
        }
    }
}
