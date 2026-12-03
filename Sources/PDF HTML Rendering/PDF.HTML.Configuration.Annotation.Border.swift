import ISO_32000

extension ISO.`32000`.HTML.Configuration.Annotation {

    public struct Border: Sendable, Equatable {

        public var width: Double

        public var style: ISO.`32000`.Border.Style.Kind

        public init(
            width: Double = 1,
            style: ISO.`32000`.Border.Style.Kind = .solid
        ) {
            self.width = width
            self.style = style
        }
    }
}
