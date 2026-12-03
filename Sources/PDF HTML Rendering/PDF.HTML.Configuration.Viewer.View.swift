import ISO_32000

extension ISO.`32000`.HTML.Configuration.Viewer {

    public struct View: Sendable, Equatable {

        public var area: ISO.`32000`.Page.Boundary

        public var clip: ISO.`32000`.Page.Boundary

        public init(
            area: ISO.`32000`.Page.Boundary = .cropBox,
            clip: ISO.`32000`.Page.Boundary = .cropBox
        ) {
            self.area = area
            self.clip = clip
        }
    }
}
