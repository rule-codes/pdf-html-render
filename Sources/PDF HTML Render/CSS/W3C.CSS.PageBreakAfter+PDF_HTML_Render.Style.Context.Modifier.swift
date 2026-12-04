import ISO_32000
import PDF_Rendering

extension W3C.CSS.PageBreakAfter: PDF_HTML_Render.Style.Context.Modifier {
    func apply(to context: inout PDF_HTML_Render.Context) {
        switch self {
        case .avoid:

            context.avoidPageBreakAfter = true

        case .always, .left, .right:

            context.forcePageBreakAfter = true

        case .auto, .global:
            break
        }
    }
}
