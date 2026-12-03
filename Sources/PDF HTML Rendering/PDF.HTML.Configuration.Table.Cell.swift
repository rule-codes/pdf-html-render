import ISO_32000

extension ISO.`32000`.HTML.Configuration.Table {

    public struct Cell: Sendable, Equatable {

        public var padding: ISO.`32000`.UserSpace.Size<1>

        public init(
            padding: ISO.`32000`.UserSpace.Size<1> = 4
        ) {
            self.padding = padding
        }
    }
}
