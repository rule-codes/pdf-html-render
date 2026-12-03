extension ISO.`32000`.HTML.Context.Style {

    public struct Snapshot {
        let style: ISO.`32000`.Context.Style.Resolved
        let margin: ISO.`32000`.Context.Margin
        let padding: ISO.`32000`.Context.Padding
        let constraint: ISO.`32000`.Context.Constraint
        let layoutBoxLLX: ISO.`32000`.UserSpace.X
        let layoutBoxURX: ISO.`32000`.UserSpace.X
        let forcePageBreakAfter: Bool
        let avoidPageBreakAfter: Bool
        let avoidPageBreakInside: Bool

        init(from context: ISO.`32000`.HTML.Context) {
            self.style = context.pdf.style
            self.margin = context.pdf.margin
            self.padding = context.pdf.padding
            self.constraint = context.pdf.constraint
            self.layoutBoxLLX = context.pdf.layout.box.llx
            self.layoutBoxURX = context.pdf.layout.box.urx
            self.forcePageBreakAfter = context.forcePageBreakAfter
            self.avoidPageBreakAfter = context.avoidPageBreakAfter
            self.avoidPageBreakInside = context.avoidPageBreakInside
        }
    }
}

extension ISO.`32000`.HTML.Context.Style.Snapshot {
    func restore(to context: inout ISO.`32000`.HTML.Context) {
        context.pdf.style = style
        context.pdf.margin = margin
        context.pdf.padding = padding
        context.pdf.constraint = constraint

        context.pdf.layout.box.llx = layoutBoxLLX
        context.pdf.layout.box.urx = layoutBoxURX
    }
}
