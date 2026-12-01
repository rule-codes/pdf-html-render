import HTML_Rendering
import PDF_Rendering
import Testing

@testable import PDF_HTML_Rendering

@Suite
struct `PDF.HTML Unencodable Tests` {

    @Test
    func `Pages throw for text no built-in encoding holds`() {
        #expect(throws: PDF.Context.Text.Error.unencodable(["中", "文"])) {
            try PDF.HTML.pages { "a 中文 中" }
        }
    }

    @Test
    func `A rendered result throws for the same text`() {
        #expect(throws: PDF.Context.Text.Error.unencodable(["Ж"])) {
            try PDF.HTML.render { "aЖb" }
        }
    }

    @Test
    func `Text every encoding holds still renders`() throws {
        let pages = try PDF.HTML.pages { "Café “quoted” ✈" }
        #expect(pages.count == 1)
    }
}
