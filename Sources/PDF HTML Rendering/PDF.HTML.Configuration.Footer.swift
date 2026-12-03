import ISO_32000

extension ISO.`32000`.HTML.Configuration {

    public struct Footer: Sendable, Equatable {

        public var height: ISO.`32000`.UserSpace.Height

        public init(
            height: ISO.`32000`.UserSpace.Height = .init(0)
        ) {
            self.height = height
        }
    }
}
