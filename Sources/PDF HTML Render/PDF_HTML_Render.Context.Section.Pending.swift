extension PDF_HTML_Render.Context.Section {
    struct Pending: Sendable {
        let level: Int
        let pageNumber: Int
        let yPosition: ISO.`32000`.UserSpace.Y
        var text: String = ""
    }
}
