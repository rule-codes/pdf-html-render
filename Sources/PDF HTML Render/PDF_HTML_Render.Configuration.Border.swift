import ISO_32000
import PDF_Rendering

extension PDF_HTML_Render.Configuration {

    /// The stroke drawn around a table and its cells.
    public struct Border: Sendable, Equatable {

        public var color: ISO.`32000`.Color

        public var width: ISO.`32000`.UserSpace.Size<1>

        public init(
            color: ISO.`32000`.Color = .gray(0.3),
            width: ISO.`32000`.UserSpace.Size<1> = 0
        ) {
            self.color = color
            self.width = width
        }
    }
}
