import PDF_Rendering
import ISO_32000
import Space

extension W3C_CSS_BoxModel.Width: ISO.`32000`.HTML.Style.Modifier {
    public func apply(to context: inout ISO.`32000`.Context, configuration: ISO.`32000`.HTML.Configuration) {
        switch self {
        case .lengthPercentage(.percentage(.literal(let percent))):

            context.constraint.width =
                context.layout.box.width
                * Scale::Scale(percent / 100.0)

        case .lengthPercentage(let lp):

            let currentSize = context.style.fontSize
            let size = ISO.`32000`.UserSpace.Size<1>(
                lp,
                currentSize: currentSize,
                baseFontSize: configuration.defaultFontSize
            )
            context.constraint.width = size.width

        case .auto:

            context.constraint.width = nil

        case .maxContent, .minContent, .fitContent, .fitContentLength, .stretch:

            context.constraint.width = nil

        case .global:

            break
        }
    }
}
