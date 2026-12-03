extension ISO.`32000`.HTML.Context.Link {

    public struct Pending: Sendable {
        public let targetId: String
        public let pageNumber: Int
        public let bounds: ISO.`32000`.UserSpace.Rectangle

        public init(targetId: String, pageNumber: Int, bounds: ISO.`32000`.UserSpace.Rectangle) {
            self.targetId = targetId
            self.pageNumber = pageNumber
            self.bounds = bounds
        }
    }
}
