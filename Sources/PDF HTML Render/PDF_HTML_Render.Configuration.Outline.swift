public import Cardinal
public import IEC_61966
import ISO_32000

extension PDF_HTML_Render.Configuration {

    @frozen public struct Outline: Sendable, Equatable {

        public var expanded: Cardinal

        public var color: IEC.`61966`.SRGB?

        public var flags: ISO.`32000`.Outline.ItemOptions

        public init(
            expanded: Cardinal = 1,
            color: IEC.`61966`.SRGB? = nil,
            flags: ISO.`32000`.Outline.ItemOptions = []
        ) {
            self.expanded = expanded
            self.color = color
            self.flags = flags
        }
    }
}
