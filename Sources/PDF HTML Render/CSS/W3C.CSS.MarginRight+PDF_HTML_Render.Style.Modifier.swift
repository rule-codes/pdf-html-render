import ISO_32000
import PDF_Render

extension W3C.CSS.MarginRight: PDF_HTML_Render.Style.Modifier {
    func apply(to context: inout PDF.Render, configuration: PDF_HTML_Render.Configuration) {
        switch self {
        case .lengthPercentage(let lp):
            let currentSize = context.style.size
            let size = ISO.`32000`.UserSpace.Size<1>(
                lp,
                currentSize: currentSize,
                baseFontSize: configuration.text.size
            )
            context.margin.right = size.width

        case .auto:

            context.margin.right = nil

        case .global:

            break
        }
    }
}
