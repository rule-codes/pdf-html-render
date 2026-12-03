extension ISO.`32000`.HTML.Context {

    public struct Section: Sendable {

        public var currentTitle: String?

        public var pageTitles: [Int: String] = [:]

        public var headings: [HeadingEntry] = []

        public var activeHeading: ActiveHeading?

        public init() {}
    }
}

extension ISO.`32000`.HTML.Context.Section {
}
