public import PDF_Rendering
import ISO_32000

extension W3C.CSS.BorderColor: ISO.`32000`.HTML.Style.Context.Modifier {
    public func apply(to context: inout ISO.`32000`.HTML.Context) {
        guard let topColor,
            let pdfColor = ISO.`32000`.Color(topColor)
        else { return }

        if context.table != nil {
            context.table?.borderColor = pdfColor
        } else {
            context.pendingTableBorderColor = pdfColor
        }
    }

    private var topColor: W3C.CSS.Color? {
        switch self {
        case .all(let color),
            .verticalHorizontal(let color, _),
            .topHorizontalBottom(let color, _, _),
            .topRightBottomLeft(let color, _, _, _):
            return color

        case .global:
            return nil
        }
    }
}
