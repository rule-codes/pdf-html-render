import PDF_Rendering

extension PDF_HTML_Render.CSS {

    struct Declaration: Sendable, Equatable {

        var property: String

        var value: String

        init(property: String, value: String) {
            self.property = property
            self.value = value
        }
    }
}
