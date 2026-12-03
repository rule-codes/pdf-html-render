import PDF_Rendering
import ISO_32000
import Space

extension W3C_CSS_Text.LineHeight: ISO.`32000`.HTML.Style.Modifier {
    public func apply(to context: inout ISO.`32000`.Context, configuration: ISO.`32000`.HTML.Configuration) {
        switch self {
        case .normal:

            context.style.lineHeight = 1.2

        case .multiple(let value):

            context.style.lineHeight = Scale::Scale(value)

        case .lengthPercentage(let lp):
            switch lp {
            case .percentage(.literal(let percent)):
                context.style.lineHeight = Scale::Scale(percent / 100.0)

            case .percentage(.calculation):

                break

            case .length:

                break

            case .calculation:

                break
            }

        case .global:
            break
        }
    }
}
