import PDF_Rendering

extension ISO.`32000`.HTML.CSS {

    public enum MediaContext: Sendable, Equatable {
        case unconditional
        case printIncludes
        case screenOnly
        case bareFeature
        case other
    }
}
