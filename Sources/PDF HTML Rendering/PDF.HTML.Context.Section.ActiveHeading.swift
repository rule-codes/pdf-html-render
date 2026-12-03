extension ISO.`32000`.HTML.Context.Section {
    public struct ActiveHeading: Sendable {
        public let level: Int
        public let pageNumber: Int
        public let yPosition: ISO.`32000`.UserSpace.Y
        public var text: String = ""
    }
}
