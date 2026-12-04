import Space

extension PDF_HTML_Render.Configuration {

    /// How text in `<sub>` or `<sup>` is set: its size as a fraction of the surrounding text, and how far it moves
    /// off the baseline, in ems.
    public struct Script: Sendable, Equatable {

        public var scale: Scale::Scale<1, Double>

        public var offset: Scale::Scale<1, Double>

        public init(scale: Scale::Scale<1, Double>, offset: Scale::Scale<1, Double>) {
            self.scale = scale
            self.offset = offset
        }
    }
}
