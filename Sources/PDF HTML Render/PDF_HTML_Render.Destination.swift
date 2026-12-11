import ISO_32000

extension PDF_HTML_Render {

    @frozen public struct Destination: Sendable {

        public let page: Int

        public let y: ISO.`32000`.UserSpace.Y
    }
}
