import Space

extension PDF_HTML_Render.Configuration {

    /// How `<sub>`, `<sup>` and `<small>` text is set.
    public struct Typography: Sendable, Equatable {

        public var sub: PDF_HTML_Render.Configuration.Script

        public var sup: PDF_HTML_Render.Configuration.Script

        /// The size of `<small>` text as a fraction of the surrounding text.
        public var small: Scale::Scale<1, Double>

        public init(
            sub: PDF_HTML_Render.Configuration.Script = .init(scale: 0.83, offset: 0.2),
            sup: PDF_HTML_Render.Configuration.Script = .init(scale: 0.83, offset: 0.4),
            small: Scale::Scale<1, Double> = 0.83
        ) {
            self.sub = sub
            self.sup = sup
            self.small = small
        }
    }
}
