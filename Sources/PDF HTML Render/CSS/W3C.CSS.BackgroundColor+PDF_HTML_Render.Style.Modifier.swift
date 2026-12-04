import ISO_32000
import PDF_Render

extension W3C.CSS.BackgroundColor: PDF_HTML_Render.Style.Modifier {
    func apply(to context: inout PDF.Render, configuration: PDF_HTML_Render.Configuration) {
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
                context.style.markup = .highlight(annotationColor)
            }

        case .global:

            break
        }
    }
}
