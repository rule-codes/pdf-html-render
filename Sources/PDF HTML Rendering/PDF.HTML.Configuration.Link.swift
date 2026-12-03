import ISO_32000

extension ISO.`32000`.HTML.Configuration {

    public struct Link: Sendable, Equatable {

        public var highlightMode: ISO.`32000`.Annotation.Link.HighlightMode

        public init(
            highlightMode: ISO.`32000`.Annotation.Link.HighlightMode = .invert
        ) {
            self.highlightMode = highlightMode
        }
    }
}
