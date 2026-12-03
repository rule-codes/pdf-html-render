import PDF_Rendering
import ISO_32000

extension ISO.`32000`.HTML.Configuration.Table {

    public struct Border: Sendable, Equatable {

        public var color: ISO.`32000`.Color

        public var width: ISO.`32000`.UserSpace.Size<1>

        public init(
            color: ISO.`32000`.Color = .gray(0.3),
            width: ISO.`32000`.UserSpace.Size<1> = 0
        ) {
            self.color = color
            self.width = width
        }
    }
}
