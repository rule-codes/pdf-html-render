import ISO_32000
import PDF_Rendering

extension PDF_HTML_Render.Configuration {

    public struct Table: Sendable, Equatable {

        /// The space between a cell's border and its content.
        public var padding: ISO.`32000`.UserSpace.Size<1>

        public var border: PDF_HTML_Render.Configuration.Border

        /// The background of header cells; nil draws none.
        public var header: ISO.`32000`.Color?

        /// The background of every second body row; nil draws none.
        public var stripe: ISO.`32000`.Color?

        public init(
            padding: ISO.`32000`.UserSpace.Size<1> = 4,
            border: PDF_HTML_Render.Configuration.Border = .init(),
            header: ISO.`32000`.Color? = .gray(0.9),
            stripe: ISO.`32000`.Color? = nil
        ) {
            self.padding = padding
            self.border = border
            self.header = header
            self.stripe = stripe
        }
    }
}
