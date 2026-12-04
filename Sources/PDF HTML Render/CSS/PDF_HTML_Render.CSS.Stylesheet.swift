import PDF_Rendering

extension PDF_HTML_Render.CSS {

    struct Stylesheet: Sendable, Equatable {

        var rules: [Rule]

        init(rules: [Rule] = []) {
            self.rules = rules
        }
    }
}
