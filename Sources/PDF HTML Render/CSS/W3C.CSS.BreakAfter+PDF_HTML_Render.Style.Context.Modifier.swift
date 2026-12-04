import PDF_Rendering

extension W3C.CSS.BreakAfter: PDF_HTML_Render.Style.Context.Modifier {
    func apply(to context: inout PDF_HTML_Render.Context) {
        switch self {

        case .avoid, .avoidPage:
            context.avoidPageBreakAfter = true

        case .always, .all, .page, .left, .right, .recto, .verso:
            context.forcePageBreakAfter = true

        case .avoidColumn, .column, .avoidRegion, .region:
            break

        case .auto, .global:
            break
        }
    }
}
