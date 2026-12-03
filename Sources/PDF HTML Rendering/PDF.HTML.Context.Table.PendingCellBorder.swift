import Direction
import Layout

extension ISO.`32000`.HTML.Context.Table {

    public struct PendingCellBorder {
        let column: Int
        let colspan: Int
        let rowspan: Int
        let isHeader: Bool
        let textAlignment: Horizontal.Alignment

        let pendingBorderTop: ISO.`32000`.HTML.Context.Element.Scope.PendingSideBorder?
        let pendingBorderRight: ISO.`32000`.HTML.Context.Element.Scope.PendingSideBorder?
        let pendingBorderBottom: ISO.`32000`.HTML.Context.Element.Scope.PendingSideBorder?
        let pendingBorderLeft: ISO.`32000`.HTML.Context.Element.Scope.PendingSideBorder?

        init(
            column: Int,
            colspan: Int,
            rowspan: Int,
            isHeader: Bool,
            textAlignment: Horizontal.Alignment,
            pendingBorderTop: ISO.`32000`.HTML.Context.Element.Scope.PendingSideBorder? = nil,
            pendingBorderRight: ISO.`32000`.HTML.Context.Element.Scope.PendingSideBorder? = nil,
            pendingBorderBottom: ISO.`32000`.HTML.Context.Element.Scope.PendingSideBorder? = nil,
            pendingBorderLeft: ISO.`32000`.HTML.Context.Element.Scope.PendingSideBorder? = nil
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
