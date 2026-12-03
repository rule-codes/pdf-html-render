import PDF_Rendering

extension W3C_CSS_Fonts.FontWeight: ISO.`32000`.HTML.Style.Modifier {
    public func apply(to context: inout ISO.`32000`.Context, configuration: ISO.`32000`.HTML.Configuration) {
        switch self {
        case .bold, .bolder:
            context.style.font = context.style.font.bold

        case .number(let weight) where weight >= 600:
            context.style.font = context.style.font.bold

        case .normal, .lighter:

            break

        case .number:

            break

        case .global:

            break
        }
    }
}
