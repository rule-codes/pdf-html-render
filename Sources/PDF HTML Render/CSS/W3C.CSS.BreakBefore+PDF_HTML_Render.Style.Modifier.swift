import PDF_Rendering

extension W3C.CSS.BreakBefore: PDF_HTML_Render.Style.Modifier {
    func apply(to context: inout ISO.`32000`.Context, configuration: PDF_HTML_Render.Configuration) {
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
