import PDF_Rendering

extension ISO.`32000`.HTML.Style.Context {

    public protocol Modifier {

        func apply(to context: inout ISO.`32000`.HTML.Context)
    }
}
