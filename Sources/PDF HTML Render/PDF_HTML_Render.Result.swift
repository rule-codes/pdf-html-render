import PDF_Rendering

extension PDF_HTML_Render {

    /// The pages of a rendered document, with the headings and named destinations found while rendering it.
    public struct Result: Sendable {

        public let pages: [ISO.`32000`.Page]

        public let headings: [PDF_HTML_Render.Heading]

        public let destinations: [String: PDF_HTML_Render.Destination]
    }
}
