extension PDF_HTML_Render.Context {

    struct Snapshot: Sendable {
        let style: PDF.Render.Style

        init(from context: PDF.Render) {
            self.style = context.style
        }
    }
}

extension PDF_HTML_Render.Context.Snapshot {
    func restore(to context: inout PDF.Render) {
        context.style = style

    }
}
