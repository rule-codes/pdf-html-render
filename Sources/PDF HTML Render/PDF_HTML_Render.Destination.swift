import ISO_32000

extension PDF_HTML_Render {

    /// Where an element with an `id` was set, so that a link to it can point there.
    public struct Destination: Sendable {

        /// The page, counted from 1.
        public let page: Int

        public let y: ISO.`32000`.UserSpace.Y

        init(page: Int, y: ISO.`32000`.UserSpace.Y) {
            self.page = page
            self.y = y
        }
    }
}
