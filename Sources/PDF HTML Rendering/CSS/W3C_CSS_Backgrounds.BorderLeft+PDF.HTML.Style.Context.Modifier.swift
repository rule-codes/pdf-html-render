public import PDF_Rendering
import ISO_32000
import W3C_CSS_Values

extension W3C_CSS_Backgrounds.BorderLeft: ISO.`32000`.HTML.Style.Context.Modifier {
    public func apply(to context: inout ISO.`32000`.HTML.Context) {
        guard case .properties(let widthKeyword, let cssStyle, let cssColor) = self else {
            return
        }

        let style = cssStyle ?? .none
        guard style != .none, style != .hidden else { return }

        let baseFontSize = context.configuration.defaultFontSize
        let currentSize = context.pdf.style.fontSize

        guard
            let width = widthKeyword.flatMap({
                pdfBorderWidth(
                    fromKeyword: $0,
                    currentSize: currentSize,
                    baseFontSize: baseFontSize
                )
            }), width != ISO.`32000`.UserSpace.Size<1>(0)
        else { return }

        guard let cssColor, let pdfColor = ISO.`32000`.Color(cssColor) else { return }

        context.pendingSideBorderLeft = .init(
            width: width,
            style: style,
            color: pdfColor
        )
    }
}
