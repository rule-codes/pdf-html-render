public import Cardinal
import ISO_32000

extension PDF_HTML_Render.Configuration {

    /// The document outline (bookmarks) built from the headings.
    public struct Outline: Sendable, Equatable {

        /// How many heading levels the viewer shows expanded.
        public var expanded: Cardinal

        public var color: ISO.`32000`.DeviceRGB?

        public var flags: ISO.`32000`.Outline.ItemOptions

        public init(
            expanded: Cardinal = 1,
            color: ISO.`32000`.DeviceRGB? = nil,
            flags: ISO.`32000`.Outline.ItemOptions = []
        ) {
            self.expanded = expanded
            self.color = color
            self.flags = flags
        }
    }
}
