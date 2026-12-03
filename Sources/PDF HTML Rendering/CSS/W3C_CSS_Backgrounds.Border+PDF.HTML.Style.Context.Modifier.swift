public import PDF_Rendering
import ISO_32000

extension W3C_CSS_Backgrounds.Border: ISO.`32000`.HTML.Style.Context.Modifier {
    public func apply(to context: inout ISO.`32000`.HTML.Context) {
        switch self {
        case .properties(let width, let style, let color):
            let baseFontSize = context.configuration.defaultFontSize
            let currentSize = context.pdf.style.fontSize

            let pdfColor: ISO.`32000`.Color? = color.flatMap { ISO.`32000`.Color($0) }
            let declaredWidth: ISO.`32000`.UserSpace.Size<1>? = width.flatMap {
                pdfBorderWidth(
                    from: $0,
                    currentSize: currentSize,
                    baseFontSize: baseFontSize
                )
            }
            let effectiveWidth: ISO.`32000`.UserSpace.Size<1>?
            effectiveWidth =
                if let style, style == .none || style == .hidden {
                    .init(0)
                } else {
                    declaredWidth
                }

            if context.table != nil {
                if let w = effectiveWidth { context.table?.borderWidth = w }
                if let c = pdfColor { context.table?.borderColor = c }
            } else {
                if let w = effectiveWidth { context.pendingTableBorderWidth = w }
                if let c = pdfColor { context.pendingTableBorderColor = c }
            }

        case .global:
            break
        }
    }
}
