import PDF_Render

extension W3C.CSS.FontStyle: PDF_HTML_Render.Style.Modifier {
    func apply(to context: inout PDF.Render, configuration: PDF_HTML_Render.Configuration) {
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
