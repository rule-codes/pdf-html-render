import PDF_Rendering
import W3C_CSS_Values

extension ISO.`32000`.HTML.Context.Element.Scope {
    public struct PendingSideBorder: Sendable {
        public let width: ISO.`32000`.UserSpace.Size<1>
        public let style: W3C_CSS_Values::LineStyle
        public let color: ISO.`32000`.Color
    }
}
