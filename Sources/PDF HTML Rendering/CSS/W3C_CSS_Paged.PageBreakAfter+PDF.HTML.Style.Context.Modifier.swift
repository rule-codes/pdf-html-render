import PDF_Rendering
import ISO_32000

extension W3C_CSS_Paged.PageBreakAfter: ISO.`32000`.HTML.Style.Context.Modifier {
    public func apply(to context: inout ISO.`32000`.HTML.Context) {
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
