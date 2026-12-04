extension PDF_HTML_Render.Context {

    struct Snapshot: Sendable {
        let style: ISO.`32000`.Context.Style.Resolved

        init(from context: ISO.`32000`.Context) {
            self.style = context.style
        }
    }
}

extension PDF_HTML_Render.Context.Snapshot {
    func restore(to context: inout ISO.`32000`.Context) {
        context.style = style

    }
}
