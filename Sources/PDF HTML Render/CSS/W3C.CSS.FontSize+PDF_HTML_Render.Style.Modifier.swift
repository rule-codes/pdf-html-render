import ISO_32000
import PDF_Render

extension W3C.CSS.FontSize: PDF_HTML_Render.Style.Modifier {
    func apply(to context: inout PDF.Render, configuration: PDF_HTML_Render.Configuration) {
        let currentSize = context.style.size
        switch self {
        case .absoluteSize(let size):
            context.style.size = ISO.`32000`.UserSpace.Size<1>(
                size,
                baseFontSize: configuration.text.size
            )

        case .relativeSize(let size):
            context.style.size = ISO.`32000`.UserSpace.Size<1>(size, currentSize: currentSize)

        case .lengthPercentage(let lp):
            context.style.size = ISO.`32000`.UserSpace.Size<1>(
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
