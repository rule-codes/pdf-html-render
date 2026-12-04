import PDF_Rendering
import W3C_CSS_Values

extension PDF_HTML_Render.Context.Element {

    struct Scope {
        let tagName: String
        let isBlock: Bool
        let style: ISO.`32000`.Context.Style.Resolved
        let llx: ISO.`32000`.UserSpace.X
        let urx: ISO.`32000`.UserSpace.X
        let preserveWhitespace: Bool
        let noWrap: Bool
        let linkURL: String?
        let internalLinkId: String?

        let savedTable: PDF_HTML_Render.Context.Table?

        let savedPendingMargin: ISO.`32000`.UserSpace.Height

        let isVoid: Bool

        var pendingBorderTop: Side? = nil
        var pendingBorderRight: Side? = nil
        var pendingBorderBottom: Side? = nil
        var pendingBorderLeft: Side? = nil
    }
}

extension PDF_HTML_Render.Context.Element.Scope {
}
