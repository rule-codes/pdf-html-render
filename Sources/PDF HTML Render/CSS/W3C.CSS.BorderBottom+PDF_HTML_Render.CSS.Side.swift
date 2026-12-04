import ISO_32000
import PDF_Rendering
import Standard_Library_Extensions

extension W3C.CSS.BorderBottom: PDF_HTML_Render.CSS.Side {
    static func applyParsedShorthand(
        width: W3C.CSS.BorderWidth?,
        style: W3C.CSS.LineStyle?,
        color: W3C.CSS.Color?,
        to context: inout PDF_HTML_Render.Context
    ) {
        W3C.CSS.BorderBottom(width: width, style: style, color: color)
            .apply(to: &context)
    }
}
