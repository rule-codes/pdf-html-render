import PDF_Render

extension W3C.CSS.BreakBefore: PDF_HTML_Render.Style.Modifier {
    func apply(to context: inout PDF.Render, configuration: PDF_HTML_Render.Configuration) {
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
