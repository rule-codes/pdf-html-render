import PDF_Rendering

extension PDF_HTML_Render.CSS {

    enum Selector: Sendable, Equatable {

        case type(String)

        case universal

        case unsupported(String)
    }
}
