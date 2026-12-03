import PDF_Rendering

extension ISO.`32000`.HTML.Configuration {

    public struct Table: Sendable, Equatable {

        public var cell: Cell

        public var border: Border

        public var headerBackground: ISO.`32000`.Color?

        public var alternatingRowColor: ISO.`32000`.Color?

        public init(
            cell: Cell = .init(),
            border: Border = .init(),
            headerBackground: ISO.`32000`.Color? = .gray(0.9),
            alternatingRowColor: ISO.`32000`.Color? = nil
        ) {
            self.cell = cell
            self.border = border
            self.headerBackground = headerBackground
            self.alternatingRowColor = alternatingRowColor
        }
    }
}
