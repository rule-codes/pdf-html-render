import PDF_Rendering

extension W3C.CSS.Color.Property: ISO.`32000`.HTML.Style.Modifier {
    public func apply(to context: inout ISO.`32000`.Context, configuration: ISO.`32000`.HTML.Configuration) {
        switch self {
        case .color(let color):
            context.style.color = ISO.`32000`.Color(color) ?? context.style.color

        case .global:

            break
        }
    }
}
