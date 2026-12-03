import PDF_Rendering
import ISO_32000

extension W3C_CSS_BoxModel.MarginRight: ISO.`32000`.HTML.Style.Modifier {
    public func apply(to context: inout ISO.`32000`.Context, configuration: ISO.`32000`.HTML.Configuration) {
        switch self {
        case .lengthPercentage(let lp):
            let currentSize = context.style.fontSize
            let size = ISO.`32000`.UserSpace.Size<1>(
                lp,
                currentSize: currentSize,
                baseFontSize: configuration.defaultFontSize
            )
            context.margin.right = size.width

        case .auto:

            context.margin.right = nil

        case .global:

            break
        }
    }
}
