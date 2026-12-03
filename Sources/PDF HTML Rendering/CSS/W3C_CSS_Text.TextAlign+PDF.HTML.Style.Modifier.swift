import Layout
import PDF_Rendering
import ISO_32000

extension W3C_CSS_Text.TextAlign: ISO.`32000`.HTML.Style.Modifier {
    public func apply(to context: inout ISO.`32000`.Context, configuration: ISO.`32000`.HTML.Configuration) {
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
