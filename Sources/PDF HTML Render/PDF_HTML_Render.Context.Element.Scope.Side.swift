import PDF_Rendering
import W3C_CSS_Values

extension PDF_HTML_Render.Context.Element.Scope {
    struct Side: Sendable {
        let width: ISO.`32000`.UserSpace.Size<1>
        let style: W3C.CSS.LineStyle
        let color: ISO.`32000`.Color
    }
}
