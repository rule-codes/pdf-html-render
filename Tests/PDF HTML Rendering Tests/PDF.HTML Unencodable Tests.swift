import HTML_Rendering
import PDF_Rendering
import Testing

@testable import PDF_HTML_Rendering

@Suite
struct `PDF.HTML Unencodable Tests` {

    @Test
    func `Pages throw for text no built-in encoding holds`() {
        #expect(throws: ISO.`32000`.Context.Text.Error.unencodable(["中", "文"])) {
            try ISO.`32000`.HTML.pages { "a 中文 中" }
        }
    }

    @Test
    func `A rendered result throws for the same text`() {
        #expect(throws: ISO.`32000`.Context.Text.Error.unencodable(["Ж"])) {
            try ISO.`32000`.HTML.render { "aЖb" }
        }
    }

    @Test
    func `Text every encoding holds still renders`() throws {
        let pages = try ISO.`32000`.HTML.pages { "Café “quoted” ✈" }
        #expect(pages.count == 1)
    }
}
