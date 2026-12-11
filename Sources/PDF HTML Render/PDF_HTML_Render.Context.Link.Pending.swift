extension PDF_HTML_Render.Context.Link {

    struct Pending: Sendable {
        let targetId: String
        let pageNumber: Int
        let bounds: ISO.`32000`.UserSpace.Rectangle
    }
}
