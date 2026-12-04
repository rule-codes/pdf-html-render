import ISO_32000
import PDF_Rendering

extension W3C.CSS.BorderStyle: PDF_HTML_Render.Style.Context.Modifier {
    func apply(to context: inout PDF_HTML_Render.Context) {
        guard let topStyle else { return }

        guard topStyle == .none || topStyle == .hidden else { return }

        let zero = ISO.`32000`.UserSpace.Size<1>(0)
        if context.table != nil {
            context.table?.borderWidth = zero
        } else {
            context.pendingTableBorderWidth = zero
        }
    }

    private var topStyle: W3C.CSS.LineStyle? {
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
