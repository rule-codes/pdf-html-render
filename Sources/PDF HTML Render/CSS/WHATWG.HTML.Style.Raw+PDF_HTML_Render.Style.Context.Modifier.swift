import CSS_HTML_Rendering
import ISO_32000
import PDF_Render
import W3C_CSS_Values

extension WHATWG.HTML.Style.Raw: PDF_HTML_Render.Style.Context.Modifier
where PropertyType: PDF_HTML_Render.CSS.Side {
    func apply(to context: inout PDF_HTML_Render.Context) {
        let parts = parseBorderShorthand(self.value)
        PropertyType.applyParsedShorthand(
            width: parts.width,
            style: parts.style,
            color: parts.color,
            to: &context
        )
    }
}
