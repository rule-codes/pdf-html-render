public import PDF_Rendering
import ISO_32000

extension W3C_CSS_Backgrounds.BorderStyle: ISO.`32000`.HTML.Style.Context.Modifier {
    public func apply(to context: inout ISO.`32000`.HTML.Context) {
        guard let topStyle else { return }

        guard topStyle == .none || topStyle == .hidden else { return }

        let zero = ISO.`32000`.UserSpace.Size<1>(0)
        if context.table != nil {
            context.table?.borderWidth = zero
        } else {
            context.pendingTableBorderWidth = zero
        }
    }

    private var topStyle: W3C_CSS_Values.LineStyle? {
        switch self {
        case .all(let style),
            .verticalHorizontal(let style, _),
            .topHorizontalBottom(let style, _, _),
            .topRightBottomLeft(let style, _, _, _):
            return style

        case .global:
            return nil
        }
    }
}
