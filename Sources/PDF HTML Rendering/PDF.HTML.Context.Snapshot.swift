extension ISO.`32000`.HTML.Context {

    public struct Snapshot: Sendable {
        public let style: ISO.`32000`.Context.Style.Resolved

        public init(from context: ISO.`32000`.Context) {
            self.style = context.style
        }
    }
}

extension ISO.`32000`.HTML.Context.Snapshot {
    public func restore(to context: inout ISO.`32000`.Context) {
        context.style = style

    }
}
