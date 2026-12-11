import ISO_32000

extension PDF_HTML_Render.Configuration {

    @frozen public struct Footer: Sendable, Equatable {

        public var height: ISO.`32000`.UserSpace.Height

        public init(
            height: ISO.`32000`.UserSpace.Height = .quantized(0)
        ) {
            self.height = height
        }
    }
}
