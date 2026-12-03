import PDF_Rendering

extension ISO.`32000`.HTML.CSS {

    public enum Selector: Sendable, Equatable {

        case type(String)

        case universal

        case unsupported(String)
    }
}
