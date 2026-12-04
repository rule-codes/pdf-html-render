import PDF_Rendering

extension W3C.CSS.BreakInside: PDF_HTML_Render.Style.Context.Modifier {
    func apply(to context: inout PDF_HTML_Render.Context) {
        switch self {

        case .avoid, .avoidPage:
            context.avoidPageBreakInside = true

        case .avoidColumn, .avoidRegion:
            break

        case .auto, .global:
            break
        }
    }
}
