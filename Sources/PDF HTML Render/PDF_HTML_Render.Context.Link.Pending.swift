extension PDF_HTML_Render.Context.Link {

    struct Pending: Sendable {
        let targetId: String
        let pageNumber: Int
        let bounds: ISO.`32000`.UserSpace.Rectangle

        init(targetId: String, pageNumber: Int, bounds: ISO.`32000`.UserSpace.Rectangle) {
            self.targetId = targetId
            self.pageNumber = pageNumber
            self.bounds = bounds
        }
    }
}
