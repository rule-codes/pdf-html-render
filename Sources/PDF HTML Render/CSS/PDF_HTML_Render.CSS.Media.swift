import PDF_Rendering

extension PDF_HTML_Render.CSS {

    enum Media: Sendable, Equatable {
        case unconditional
        case printIncludes
        case screenOnly
        case bareFeature
        case other
    }
}
