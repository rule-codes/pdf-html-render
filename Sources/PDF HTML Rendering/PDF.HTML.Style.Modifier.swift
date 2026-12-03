import PDF_Rendering

extension ISO.`32000`.HTML.Style {

    public protocol Modifier {

        func apply(to context: inout ISO.`32000`.Context, configuration: ISO.`32000`.HTML.Configuration)
    }
}
