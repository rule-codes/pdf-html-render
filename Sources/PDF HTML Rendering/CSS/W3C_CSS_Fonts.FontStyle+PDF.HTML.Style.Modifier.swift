import PDF_Rendering

extension W3C_CSS_Fonts.FontStyle: ISO.`32000`.HTML.Style.Modifier {
    public func apply(to context: inout ISO.`32000`.Context, configuration: ISO.`32000`.HTML.Configuration) {
        switch self {
        case .italic, .oblique, .obliqueAngle:
            context.style.font = context.style.font.italic

        case .normal:

            break

        case .global:

            break
        }
    }
}
