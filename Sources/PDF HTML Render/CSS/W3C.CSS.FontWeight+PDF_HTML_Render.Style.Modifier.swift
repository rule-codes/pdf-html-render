import PDF_Rendering

extension W3C.CSS.FontWeight: PDF_HTML_Render.Style.Modifier {
    func apply(to context: inout ISO.`32000`.Context, configuration: PDF_HTML_Render.Configuration) {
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
