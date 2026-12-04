extension PDF_HTML_Render.Context.Table.Grid {

    struct Span: Sendable {

        let originRow: Int

        let originColumn: Int

        let rowSpan: Int

        let colSpan: Int

        init(originRow: Int, originColumn: Int, rowSpan: Int, colSpan: Int) {
            self.originRow = originRow
            self.originColumn = originColumn
            self.rowSpan = rowSpan
            self.colSpan = colSpan
        }
    }
}
