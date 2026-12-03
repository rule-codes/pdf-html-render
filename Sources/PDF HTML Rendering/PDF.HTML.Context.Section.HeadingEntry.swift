extension ISO.`32000`.HTML.Context.Section {

    public struct HeadingEntry: Sendable {
        public let level: Int
        public let text: String
        public let pageNumber: Int
        public let yPosition: ISO.`32000`.UserSpace.Y

        public init(level: Int, text: String, pageNumber: Int, yPosition: ISO.`32000`.UserSpace.Y) {
            self.level = level
            self.text = text
            self.pageNumber = pageNumber
            self.yPosition = yPosition
        }
    }
}
