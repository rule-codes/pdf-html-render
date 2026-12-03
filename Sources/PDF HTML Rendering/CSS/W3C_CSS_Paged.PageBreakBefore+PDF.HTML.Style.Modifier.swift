import PDF_Rendering
import ISO_32000

extension W3C_CSS_Paged.PageBreakBefore: ISO.`32000`.HTML.Style.Modifier {
    public func apply(to context: inout ISO.`32000`.Context, configuration: ISO.`32000`.HTML.Configuration) {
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
