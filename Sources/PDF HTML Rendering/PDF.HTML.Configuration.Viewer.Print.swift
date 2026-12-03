import ISO_32000

extension ISO.`32000`.HTML.Configuration.Viewer {

    public struct Print: Sendable, Equatable {

        public var area: ISO.`32000`.Page.Boundary

        public var clip: ISO.`32000`.Page.Boundary

        public var scaling: ISO.`32000`.Print.Scaling

        public init(
            area: ISO.`32000`.Page.Boundary = .cropBox,
            clip: ISO.`32000`.Page.Boundary = .cropBox,
            scaling: ISO.`32000`.Print.Scaling = .appDefault
        ) {
            self.area = area
            self.clip = clip
            self.scaling = scaling
        }
    }
}
