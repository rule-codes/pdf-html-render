import PDF_Rendering
import ISO_32000

extension W3C_CSS_Text.WhiteSpace: ISO.`32000`.HTML.Style.Modifier {
    public func apply(to context: inout ISO.`32000`.Context, configuration: ISO.`32000`.HTML.Configuration) {

        switch self {
        case .normal:
            context.mode.preserveWhitespace = false
            context.mode.noWrap = false

        case .nowrap:
            context.mode.preserveWhitespace = false
            context.mode.noWrap = true

        case .pre:
            context.mode.preserveWhitespace = true
            context.mode.noWrap = true

        case .preWrap, .breakSpaces:
            context.mode.preserveWhitespace = true
            context.mode.noWrap = false

        case .preLine:
            context.mode.preserveWhitespace = false
            context.mode.noWrap = false

        case .global:
            break
        }
    }
}
