import PDF_Rendering

extension W3C.CSS.PageBreakInside: PDF_HTML_Render.Style.Context.Modifier {
    func apply(to context: inout PDF_HTML_Render.Context) {
        switch self {
        case .avoid:

            context.avoidPageBreakInside = true

        case .auto, .global:

            break
        }
    }
}
