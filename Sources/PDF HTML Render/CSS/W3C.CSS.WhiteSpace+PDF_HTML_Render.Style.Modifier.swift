import ISO_32000
import PDF_Render

extension W3C.CSS.WhiteSpace: PDF_HTML_Render.Style.Modifier {
    func apply(to context: inout PDF.Render, configuration: PDF_HTML_Render.Configuration) {

        switch self {
        case .normal:
            context.mode.preformatted = false
            context.mode.nowrap = false

        case .nowrap:
            context.mode.preformatted = false
            context.mode.nowrap = true

        case .pre:
            context.mode.preformatted = true
            context.mode.nowrap = true

        case .preWrap, .breakSpaces:
            context.mode.preformatted = true
            context.mode.nowrap = false

        case .preLine:
            context.mode.preformatted = false
            context.mode.nowrap = false

        case .global:
            break
        }
    }
}
