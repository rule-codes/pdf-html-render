import PDF_Rendering

extension ISO.`32000`.HTML.Context.Table {

    struct Recording: @unchecked Sendable {

        var commands: [Command] = []

        let savedY: ISO.`32000`.UserSpace.Y

        var elementDepth: Int = 0

        var pushedIsVoid: [Bool] = []

        var columnCount: Int = 0

        var pendingColspan: Int = 1

        var pendingCellWidthPercent: Double?

        var pendingCellHorizontalPadding: Double = 0

        var columnWidthWeights: [Int: Double] = [:]

        var columnMinContentWidths: [Int: ISO.`32000`.UserSpace.Width] = [:]
        var columnMaxContentWidths: [Int: ISO.`32000`.UserSpace.Width] = [:]

        var cellsPushedInCurrentRow: Int = 0

        var topLevelRowIndex: Int = 0

        var currentCellColumn: Int? = nil
        var currentCellMinWidth: ISO.`32000`.UserSpace.Width = .init(0)
        var currentCellMaxWidth: ISO.`32000`.UserSpace.Width = .init(0)

        var currentCellPadding: Double = 0

        var currentLineWidth: ISO.`32000`.UserSpace.Width = .init(0)
    }
}
