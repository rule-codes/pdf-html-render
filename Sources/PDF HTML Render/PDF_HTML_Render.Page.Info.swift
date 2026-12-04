extension PDF_HTML_Render.Page {

    /// What a page header or footer can show about the page it is drawn on.
    public struct Info: Sendable {

        /// The page, counted from 1.
        public let number: Int

        /// How many pages the document has.
        public let count: Int

        /// The text of the last level 1 to 3 heading that starts on this page; nil on a page without one.
        public let section: String?

        public let title: String?

        // swift-linter:disable:next raw concept
        // REASON: the document date as display text for a page header or footer, passed through from PDF_HTML_Render.Configuration.date; the author's own wording, so ISO_8601.CalendarDate and Gregorian.Date would refuse or reformat it.
        public let date: String?

        init(
            number: Int,
            count: Int,
            section: String? = nil,
            title: String? = nil,
            // swift-linter:disable:next raw concept
            // REASON: the document date as display text for a page header or footer, passed through from PDF_HTML_Render.Configuration.date; the author's own wording, so ISO_8601.CalendarDate and Gregorian.Date would refuse or reformat it.
            date: String? = nil
        ) {
            self.number = number
            self.count = count
            self.section = section
            self.title = title
            self.date = date
        }
    }
}
