import ISO_32000

extension PDF_HTML_Render {

    /// A heading met while rendering: its level, its text and where it was set.
    public struct Heading: Sendable {

        /// The heading's rank, 1 for `<h1>` through 6 for `<h6>`.
        public let level: Int

        public let text: String

        /// The page the heading is on, counted from 1.
        public let page: Int

        public let y: ISO.`32000`.UserSpace.Y

        init(level: Int, text: String, page: Int, y: ISO.`32000`.UserSpace.Y) {
            self.level = level
            self.text = text
            self.page = page
            self.y = y
        }
    }
}
