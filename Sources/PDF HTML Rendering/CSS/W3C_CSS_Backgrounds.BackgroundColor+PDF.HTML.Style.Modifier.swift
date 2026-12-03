import PDF_Rendering
import ISO_32000

extension W3C_CSS_Backgrounds.BackgroundColor: ISO.`32000`.HTML.Style.Modifier {
    public func apply(to context: inout ISO.`32000`.Context, configuration: ISO.`32000`.HTML.Configuration) {
        switch self {
        case .color(let color):

            if let pdfColor = ISO.`32000`.Color(color) {
                let annotationColor: ISO.`32000`.Annotation.Color =
                    switch pdfColor {
                    case .gray(let g): .gray(g)
                    case .rgb(let r, let g, let b): .rgb(red: r, green: g, blue: b)

                    case .cmyk(let c, let m, let y, let k):
                        .cmyk(cyan: c, magenta: m, yellow: y, black: k)
                    }
                context.style.textMarkup = .highlight(annotationColor)
            }

        case .global:

            break
        }
    }
}
