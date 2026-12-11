import Space

extension PDF_HTML_Render.Configuration {

    @frozen public struct Script: Sendable, Equatable {

        public var scale: Scale::Scale<1, Double>

        public var offset: Scale::Scale<1, Double>

        public init(scale: Scale::Scale<1, Double>, offset: Scale::Scale<1, Double>) {
            self.scale = scale
            self.offset = offset
        }
    }
}
