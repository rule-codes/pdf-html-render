import ISO_32000
import PDF_Rendering

extension W3C.CSS.Margin: PDF_HTML_Render.Style.Modifier {
    func apply(to context: inout ISO.`32000`.Context, configuration: PDF_HTML_Render.Configuration) {
        let currentSize = context.style.fontSize

        switch self {
        case .auto:

            context.margin.top = nil
            context.margin.right = nil
            context.margin.bottom = nil
            context.margin.left = nil

        case .all(let lp):
            let size = ISO.`32000`.UserSpace.Size<1>(
                lp,
                currentSize: currentSize,
                baseFontSize: configuration.text.size
            )
            context.margin.top = size.height
            context.margin.right = size.width
            context.margin.bottom = size.height
            context.margin.left = size.width

        case .verticalHorizontal(let vertical, let horizontal):
            let vSize = ISO.`32000`.UserSpace.Size<1>(
                vertical,
                currentSize: currentSize,
                baseFontSize: configuration.text.size
            )
            let hSize = ISO.`32000`.UserSpace.Size<1>(
                horizontal,
                currentSize: currentSize,
                baseFontSize: configuration.text.size
            )
            context.margin.top = vSize.height
            context.margin.right = hSize.width
            context.margin.bottom = vSize.height
            context.margin.left = hSize.width

        case .topHorizontalBottom(let top, let horizontal, let bottom):
            top.apply(to: &context, configuration: configuration)
            let hSize = ISO.`32000`.UserSpace.Size<1>(
                horizontal,
                currentSize: currentSize,
                baseFontSize: configuration.text.size
            )
            context.margin.right = hSize.width
            context.margin.left = hSize.width
            bottom.apply(to: &context, configuration: configuration)

        case .sides(let top, let right, let bottom, let left):
            top.apply(to: &context, configuration: configuration)
            right.apply(to: &context, configuration: configuration)
            bottom.apply(to: &context, configuration: configuration)
            left.apply(to: &context, configuration: configuration)

        case .global:

            break
        }
    }
}
