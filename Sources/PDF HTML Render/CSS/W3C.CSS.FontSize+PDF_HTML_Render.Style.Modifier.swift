import ISO_32000
import PDF_Rendering

extension W3C.CSS.FontSize: PDF_HTML_Render.Style.Modifier {
    func apply(to context: inout ISO.`32000`.Context, configuration: PDF_HTML_Render.Configuration) {
        let currentSize = context.style.fontSize
        switch self {
        case .absoluteSize(let size):
            context.style.fontSize = ISO.`32000`.UserSpace.Size<1>(
                size,
                baseFontSize: configuration.text.size
            )

        case .relativeSize(let size):
            context.style.fontSize = ISO.`32000`.UserSpace.Size<1>(size, currentSize: currentSize)

        case .lengthPercentage(let lp):
            context.style.fontSize = ISO.`32000`.UserSpace.Size<1>(
                lp,
                currentSize: currentSize,
                baseFontSize: configuration.text.size
            )

        case .math:

            break

        case .global:

            break
        }
    }
}
