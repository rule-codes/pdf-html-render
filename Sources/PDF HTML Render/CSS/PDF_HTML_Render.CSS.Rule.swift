import PDF_Rendering

extension PDF_HTML_Render.CSS {

    struct Rule: Sendable, Equatable {
        var selectors: [Selector]
        var declarations: [Declaration]
        var mediaContext: Media

        init(
            selectors: [Selector],
            declarations: [Declaration],
            mediaContext: Media = .unconditional
        ) {
            self.selectors = selectors
            self.declarations = declarations
            self.mediaContext = mediaContext
        }
    }
}
