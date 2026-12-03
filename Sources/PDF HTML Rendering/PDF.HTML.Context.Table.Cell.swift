import PDF_Rendering

extension ISO.`32000`.HTML.Context.Table {

    public struct Cell {
        private let table: ISO.`32000`.HTML.Context.Table
        private let row: Int?
        private let column: Int?
        private let colspan: Int
        private let rowspan: Int

        internal init(
            table: ISO.`32000`.HTML.Context.Table,
            row: Int?,
            column: Int?,
            colspan: Int,
            rowspan: Int
        ) {
            self.table = table
            self.row = row
            self.column = column
            self.colspan = colspan
            self.rowspan = rowspan
        }
    }
}

extension ISO.`32000`.HTML.Context.Table.Cell {

    public var padding: ISO.`32000`.UserSpace.Size<1> {
        table._cellPadding
    }

    public func callAsFunction(
        row: Int,
        column: Int,
        colspan: Int = 1,
        rowspan: Int = 1
    ) -> Self {
        Self(table: table, row: row, column: column, colspan: colspan, rowspan: rowspan)
    }

    public var bounds: ISO.`32000`.UserSpace.Rectangle {
        guard let row, let column else {
            preconditionFailure(
                "Cell must be positioned with cell(row:column:) to access bounds"
            )
        }
        let x = table.xForColumn(column)
        let y = table.yForRow(row)
        let width = table.widthForColumns(column, count: colspan)
        let height = table.heightForRows(row, count: rowspan)
        return ISO.`32000`.UserSpace.Rectangle(x: x, y: y, width: width, height: height)
    }

    public var content: ISO.`32000`.UserSpace.Rectangle {
        bounds.insetBy(dx: table._cellPadding.width, dy: table._cellPadding.height)
    }
}
