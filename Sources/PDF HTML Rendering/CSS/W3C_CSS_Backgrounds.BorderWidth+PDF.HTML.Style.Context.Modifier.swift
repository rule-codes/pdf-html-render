public import PDF_Rendering
import ISO_32000

extension W3C_CSS_Backgrounds.BorderWidth: ISO.`32000`.HTML.Style.Context.Modifier {
    public func apply(to context: inout ISO.`32000`.HTML.Context) {
        switch self {
        case .values(let values):
            let baseFontSize = context.configuration.defaultFontSize
            let currentSize = context.pdf.style.fontSize
            guard
                let width = pdfWidth(
                    fromKeyword: values.top,
                    currentSize: currentSize,
                    baseFontSize: baseFontSize
                )
            else { return }

            if context.table != nil {
                context.table?.borderWidth = width
            } else {
                context.pendingTableBorderWidth = width
            }

        case .global:
            break
        }
    }
}

private func pdfWidth(
    fromKeyword keyword: W3C_CSS_Backgrounds.BorderWidth.Width,
    currentSize: ISO.`32000`.UserSpace.Size<1>,
    baseFontSize: ISO.`32000`.UserSpace.Size<1>
) -> ISO.`32000`.UserSpace.Size<1>? {
    switch keyword {
    case .thin: return .init(0.75)
    case .medium: return .init(2.25)
    case .thick: return .init(3.75)

    case .length(let length):
        return ISO.`32000`.UserSpace.Size<1>(
            length,
            currentSize: currentSize,
            baseFontSize: baseFontSize
        )
    }
}
