import ISO_32000
import PDF_Render

extension W3C.CSS.Height: PDF_HTML_Render.Style.Modifier {
    func apply(to context: inout PDF.Render, configuration: PDF_HTML_Render.Configuration) {
        switch self {
        case .lengthPercentage(let lp):
            let currentSize = context.style.size
            let size = ISO.`32000`.UserSpace.Size<1>(
                lp,
                currentSize: currentSize,
                baseFontSize: configuration.text.size
            )
            context.constraint.height = size.height

        case .auto:

            context.constraint.height = nil

        case .maxContent, .minContent, .fitContent, .fitContentLength, .stretch:

            context.constraint.height = nil

        case .global:

            break
        }
    }
}
