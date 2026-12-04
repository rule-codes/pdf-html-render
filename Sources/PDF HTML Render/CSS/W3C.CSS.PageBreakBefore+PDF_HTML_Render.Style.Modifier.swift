import ISO_32000
import PDF_Rendering

extension W3C.CSS.PageBreakBefore: PDF_HTML_Render.Style.Modifier {
    func apply(to context: inout ISO.`32000`.Context, configuration: PDF_HTML_Render.Configuration) {
        switch self {
        case .always:

            guard !context.page.isEmpty else { break }
            context.page.new()

        case .auto, .avoid:
            break

        case .left, .right:
            guard !context.page.isEmpty else { break }
            context.page.new()

        case .global:
            break
        }
    }
}
