import PDF_Rendering
import W3C_CSS_Values

extension ISO.`32000`.HTML.Context.Element {

    public struct Scope {
        let tagName: String
        let isBlock: Bool
        let style: ISO.`32000`.Context.Style.Resolved
        let llx: ISO.`32000`.UserSpace.X
        let urx: ISO.`32000`.UserSpace.X
        let preserveWhitespace: Bool
        let noWrap: Bool
        let linkURL: String?
        let internalLinkId: String?

        let savedTable: ISO.`32000`.HTML.Context.Table?

        let savedPendingMargin: ISO.`32000`.UserSpace.Height

        let isVoid: Bool

        var pendingBorderTop: PendingSideBorder? = nil
        var pendingBorderRight: PendingSideBorder? = nil
        var pendingBorderBottom: PendingSideBorder? = nil
        var pendingBorderLeft: PendingSideBorder? = nil
    }
}

extension ISO.`32000`.HTML.Context.Element.Scope {
}
