import PDF_Rendering

extension PDF_HTML_Render.Context.Table {

    struct Header: Sendable {

        var cells: [Cell]?

        var isCapturing: Bool = false

        var pendingCells: [Cell] = []

        var rowHeight: ISO.`32000`.UserSpace.Height = .zero
    }
}

extension PDF_HTML_Render.Context.Table.Header {

    var hasHeader: Bool { cells != nil && !(cells?.isEmpty ?? true) }

    mutating func finalizeCapture() {
        if !pendingCells.isEmpty {
            cells = pendingCells
            pendingCells = []
        }
        isCapturing = false
    }

    mutating func startCapturing() {
        isCapturing = true
        pendingCells = []
    }

    mutating func addCell(_ cell: Cell) {
        if isCapturing {
            pendingCells.append(cell)
        }
    }
}
