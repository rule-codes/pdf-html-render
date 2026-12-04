import ISO_32000
import Layout
import PDF_Rendering

extension W3C.CSS.TextAlign: PDF_HTML_Render.Style.Modifier {
    func apply(to context: inout ISO.`32000`.Context, configuration: PDF_HTML_Render.Configuration) {
        switch self {
        case .left, .start:
            context.style.textAlign = .leading

        case .center:
            context.style.textAlign = .center

        case .right, .end:
            context.style.textAlign = .trailing

        case .justify:

            context.style.textAlign = .leading

        default:
            break
        }
    }
}
