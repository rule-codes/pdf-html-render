import ISO_32000
import PDF_Rendering
import W3C_CSS_Text

extension PDF_HTML_Render.Configuration {

    /// The text style a document starts from, before any CSS applies.
    public struct Text: Sendable {

        public var font: ISO.`32000`.Font

        public var size: ISO.`32000`.UserSpace.Size<1>

        public var color: ISO.`32000`.Color

        /// The CSS `line-height` of body text.
        public var leading: W3C.CSS.LineHeight

        public init(
            font: ISO.`32000`.Font = .times,
            size: ISO.`32000`.UserSpace.Size<1> = 12,
            color: ISO.`32000`.Color = .black,
            leading: W3C.CSS.LineHeight = .normal
        ) {
            self.font = font
            self.size = size
            self.color = color
            self.leading = leading
        }
    }
}
