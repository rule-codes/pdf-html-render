import PDF_Rendering

extension W3C.CSS.PageBreakInside: ISO.`32000`.HTML.Style.Context.Modifier {
    public func apply(to context: inout ISO.`32000`.HTML.Context) {
        switch self {
        case .avoid:

            context.avoidPageBreakInside = true

        case .auto, .global:

            break
        }
    }
}
