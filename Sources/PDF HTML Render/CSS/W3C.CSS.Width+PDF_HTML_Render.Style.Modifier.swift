import ISO_32000
import PDF_Rendering
import Space

extension W3C.CSS.Width: PDF_HTML_Render.Style.Modifier {
    func apply(to context: inout ISO.`32000`.Context, configuration: PDF_HTML_Render.Configuration) {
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
                baseFontSize: configuration.text.size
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
