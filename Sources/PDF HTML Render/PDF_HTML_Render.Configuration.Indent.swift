import ISO_32000

extension PDF_HTML_Render.Configuration {

    @frozen public struct Indent: Sendable, Equatable {

        public var list: ISO.`32000`.UserSpace.Width

        public var blockquote: ISO.`32000`.UserSpace.Width

        public var figure: ISO.`32000`.UserSpace.Width

        public init(
            list: ISO.`32000`.UserSpace.Width = .quantized(30),
            blockquote: ISO.`32000`.UserSpace.Width = .quantized(30),
            figure: ISO.`32000`.UserSpace.Width = .quantized(40)
        ) {
            self.list = list
            self.blockquote = blockquote
            self.figure = figure
        }
    }
}
