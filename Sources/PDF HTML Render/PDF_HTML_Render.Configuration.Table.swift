import ISO_32000
import PDF_Render

extension PDF_HTML_Render.Configuration {

    @frozen public struct Table: Sendable, Equatable {

        public var padding: ISO.`32000`.UserSpace.Size<1>

        public var border: PDF_HTML_Render.Configuration.Border

        public var header: ISO.`32000`.Color?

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
