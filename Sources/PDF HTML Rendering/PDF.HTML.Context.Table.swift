import Dictionary
import HTML_Rendering_Core
import Layout
import PDF_Rendering
import Renderer

extension ISO.`32000`.HTML.Context {

    public struct Table {

        public var bounds: ISO.`32000`.UserSpace.Rectangle

        public var columnWidths: [ISO.`32000`.UserSpace.Width] {
            didSet {

                _recomputeCumulativeColumnWidths()
            }
        }

        public var rowHeights: [ISO.`32000`.UserSpace.Height] {
            didSet {

                _recomputeCumulativeRowHeights()
            }
        }

        private var _cumulativeColumnWidths: [ISO.`32000`.UserSpace.Width] = [.zero]

        private var _cumulativeRowHeights: [ISO.`32000`.UserSpace.Height] = [.zero]

        public var spans: Grid = .init()

        public var currentRow: Int = 0

        public var currentColumn: Int = 0

        internal var _cellPadding: ISO.`32000`.UserSpace.Size<1>

        public var borderColor: ISO.`32000`.Color

        public var borderWidth: ISO.`32000`.UserSpace.Size<1>

        public var headerBackground: ISO.`32000`.Color?

        public var alternatingRowColor: ISO.`32000`.Color?

        public var totalRowsRendered: Int = 0

        public var columnsInitialized: Bool = false

        public var hasExplicitWidth: Bool = false

        var recording: Recording?

        public var maxCellHeightInCurrentRow: ISO.`32000`.UserSpace.Height = ISO.`32000`.UserSpace.Height(0)

        public var pendingCellBorders: [PendingCellBorder] = []

        public var deferredSpanningCells: [Deferred] = []

        public var header: Header = .init()

        public var tableStartY: ISO.`32000`.UserSpace.Y = ISO.`32000`.UserSpace.Y(0)

        public var tableEndY: ISO.`32000`.UserSpace.Y = ISO.`32000`.UserSpace.Y(0)

        public var horizontalLineSkips: [Int: [(start: Int, end: Int)]] = [:]

        public var verticalLineSkips: [Int: [(start: Int, end: Int)]] = [:]

        public var currentRowMaxAscent: ISO.`32000`.UserSpace.Height = .init(0)

        public var currentRowMaxDescent: ISO.`32000`.UserSpace.Height = .init(0)

        public var currentFragmentStartY: ISO.`32000`.UserSpace.Y = ISO.`32000`.UserSpace.Y(0)

        public var currentFragmentEndY: ISO.`32000`.UserSpace.Y = ISO.`32000`.UserSpace.Y(0)

        public init(
            bounds: ISO.`32000`.UserSpace.Rectangle,
            columnWidths: [ISO.`32000`.UserSpace.Width],
            rowHeights: [ISO.`32000`.UserSpace.Height],
            cellPadding: ISO.`32000`.UserSpace.Size<1> = 4,
            borderColor: ISO.`32000`.Color = .gray(0.3),
            borderWidth: ISO.`32000`.UserSpace.Size<1> = 0.5,
            headerBackground: ISO.`32000`.Color? = .gray(0.9),
            alternatingRowColor: ISO.`32000`.Color? = nil
        ) {
            self.bounds = bounds
            self.columnWidths = columnWidths
            self.rowHeights = rowHeights
            self._cellPadding = cellPadding
            self.borderColor = borderColor
            self.borderWidth = borderWidth
            self.headerBackground = headerBackground
            self.alternatingRowColor = alternatingRowColor

            _recomputeCumulativeColumnWidths()
            _recomputeCumulativeRowHeights()
        }
    }
}

extension ISO.`32000`.HTML.Context.Table {

    private mutating func _recomputeCumulativeColumnWidths() {
        var cumulative: [ISO.`32000`.UserSpace.Width] = [.zero]
        cumulative.reserveCapacity(columnWidths.count + 1)
        var sum: ISO.`32000`.UserSpace.Width = .zero
        for width in columnWidths {
            sum += width
            cumulative.append(sum)
        }
        _cumulativeColumnWidths = cumulative
    }

    private mutating func _recomputeCumulativeRowHeights() {
        var cumulative: [ISO.`32000`.UserSpace.Height] = [.zero]
        cumulative.reserveCapacity(rowHeights.count + 1)
        var sum: ISO.`32000`.UserSpace.Height = .zero
        for height in rowHeights {
            sum += height
            cumulative.append(sum)
        }
        _cumulativeRowHeights = cumulative
    }

    public var columnCount: Int { columnWidths.count }

    public var rowCount: Int { rowHeights.count }

    public func xForColumn(_ column: Int) -> ISO.`32000`.UserSpace.X {
        let offset = widthForColumns(0, count: column)
        return bounds.llx + offset
    }

    public func yForRow(_ row: Int) -> ISO.`32000`.UserSpace.Y {
        let offset = heightForRows(0, count: row)
        return bounds.lly + offset
    }

    public func widthForColumns(_ startColumn: Int, count: Int) -> ISO.`32000`.UserSpace.Width {
        let endColumn = min(startColumn + count, columnWidths.count)
        guard endColumn > startColumn else { return .zero }

        return _cumulativeColumnWidths[endColumn] - _cumulativeColumnWidths[startColumn]
    }

    public func heightForRows(_ startRow: Int, count: Int) -> ISO.`32000`.UserSpace.Height {
        let endRow = min(startRow + count, rowHeights.count)
        guard endRow > startRow else { return .zero }

        return _cumulativeRowHeights[endRow] - _cumulativeRowHeights[startRow]
    }

    public var cell: Cell {
        Cell(table: self, row: nil, column: nil, colspan: 1, rowspan: 1)
    }

    public mutating func advanceToNextAvailableColumn() {
        while currentColumn < columnCount
            && spans.isOccupied(row: totalRowsRendered, column: currentColumn)
        {
            currentColumn += 1
        }
    }
}
