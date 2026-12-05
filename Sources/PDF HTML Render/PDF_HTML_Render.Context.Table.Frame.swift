import Direction
import Layout

extension PDF_HTML_Render.Context.Table {

    struct Frame {
        let column: Int
        let colspan: Int
        let rowspan: Int
        let isHeader: Bool
        let textAlignment: Direction::Direction.Horizontal.Alignment

        let pendingBorderTop: PDF_HTML_Render.Context.Element.Scope.Side?
        let pendingBorderRight: PDF_HTML_Render.Context.Element.Scope.Side?
        let pendingBorderBottom: PDF_HTML_Render.Context.Element.Scope.Side?
        let pendingBorderLeft: PDF_HTML_Render.Context.Element.Scope.Side?

        init(
            column: Int,
            colspan: Int,
            rowspan: Int,
            isHeader: Bool,
            textAlignment: Direction::Direction.Horizontal.Alignment,
            pendingBorderTop: PDF_HTML_Render.Context.Element.Scope.Side? = nil,
            pendingBorderRight: PDF_HTML_Render.Context.Element.Scope.Side? = nil,
            pendingBorderBottom: PDF_HTML_Render.Context.Element.Scope.Side? = nil,
            pendingBorderLeft: PDF_HTML_Render.Context.Element.Scope.Side? = nil
        ) {
            self.column = column
            self.colspan = colspan
            self.rowspan = rowspan
            self.isHeader = isHeader
            self.textAlignment = textAlignment
            self.pendingBorderTop = pendingBorderTop
            self.pendingBorderRight = pendingBorderRight
            self.pendingBorderBottom = pendingBorderBottom
            self.pendingBorderLeft = pendingBorderLeft
        }
    }
}
