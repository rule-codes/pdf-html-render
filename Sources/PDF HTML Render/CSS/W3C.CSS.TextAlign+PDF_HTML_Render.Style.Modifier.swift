import ISO_32000
import Layout
import PDF_Render

extension W3C.CSS.TextAlign: PDF_HTML_Render.Style.Modifier {
    func apply(to context: inout PDF.Render, configuration: PDF_HTML_Render.Configuration) {
        switch self {
        case .left, .start:
            context.style.alignment = .leading

        case .center:
            context.style.alignment = .center

        case .right, .end:
            context.style.alignment = .trailing

        case .justify:

            context.style.alignment = .leading

        default:
            break
        }
    }
}
