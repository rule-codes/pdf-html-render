import PDF_Rendering

extension W3C_CSS_Multicolumn.BreakBefore: ISO.`32000`.HTML.Style.Modifier {
    public func apply(to context: inout ISO.`32000`.Context, configuration: ISO.`32000`.HTML.Configuration) {
        switch self {

        case .always, .all, .page:
            guard !context.page.isEmpty else { break }
            context.page.new()

        case .left, .right, .recto, .verso:
            guard !context.page.isEmpty else { break }
            context.page.new()

        case .avoid, .avoidPage:
            break

        case .avoidColumn, .column, .avoidRegion, .region:
            break

        case .auto, .global:
            break
        }
    }
}
