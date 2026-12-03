import PDF_Rendering
import ISO_32000

extension W3C_CSS_Fonts.FontSize: ISO.`32000`.HTML.Style.Modifier {
    public func apply(to context: inout ISO.`32000`.Context, configuration: ISO.`32000`.HTML.Configuration) {
        let currentSize = context.style.fontSize
        switch self {
        case .absoluteSize(let size):
            context.style.fontSize = ISO.`32000`.UserSpace.Size<1>(
                size,
                baseFontSize: configuration.defaultFontSize
            )

        case .relativeSize(let size):
            context.style.fontSize = ISO.`32000`.UserSpace.Size<1>(size, currentSize: currentSize)

        case .lengthPercentage(let lp):
            context.style.fontSize = ISO.`32000`.UserSpace.Size<1>(
                lp,
                currentSize: currentSize,
                baseFontSize: configuration.defaultFontSize
            )

        case .math:

            break

        case .global:

            break
        }
    }
}
