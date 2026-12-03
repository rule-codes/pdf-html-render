extension ISO.`32000`.HTML.Context.Link {

    public struct Destination: Sendable {
        public let pageNumber: Int
        public let yPosition: ISO.`32000`.UserSpace.Y

        public init(pageNumber: Int, yPosition: ISO.`32000`.UserSpace.Y) {
            self.pageNumber = pageNumber
            self.yPosition = yPosition
        }
    }
}
