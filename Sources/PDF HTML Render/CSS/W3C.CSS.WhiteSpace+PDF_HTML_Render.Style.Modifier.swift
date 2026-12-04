import ISO_32000
import PDF_Rendering

extension W3C.CSS.WhiteSpace: PDF_HTML_Render.Style.Modifier {
    func apply(to context: inout ISO.`32000`.Context, configuration: PDF_HTML_Render.Configuration) {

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
