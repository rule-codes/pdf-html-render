import HTML_Rendering
import PDF_HTML_Rendering
import PDF_Rendering
import Test_Snapshot
import Testing
import Tests_Inline_Snapshot

@Suite
struct `Outline Snapshot Tests` {
}

extension `Outline Snapshot Tests` {
    @Suite struct Snapshot {}
}

extension OutlineSnapshotTests.Snapshot {
    @Test
    func `outline generation`() throws {
        let document = try ISO.`32000`.Document(generateOutline: true) {
            WHATWG.HTML.Document {
                WHATWG.HTML.H1.Element { "Chapter 1: Introduction" }
                WHATWG.HTML.Paragraph.Element { "Introduction content goes here." }
                WHATWG.HTML.H2.Element { "1.1 Background" }
                WHATWG.HTML.Paragraph.Element { "Background information." }
                WHATWG.HTML.H2.Element { "1.2 Objectives" }
                WHATWG.HTML.Paragraph.Element { "Project objectives." }
                WHATWG.HTML.H3.Element { "1.2.1 Primary Goals" }
                WHATWG.HTML.Paragraph.Element { "Primary goals description." }
                WHATWG.HTML.H1.Element { "Chapter 2: Method" }
                WHATWG.HTML.Paragraph.Element { "Method description." }
                WHATWG.HTML.H2.Element { "2.1 Approach" }
                WHATWG.HTML.Paragraph.Element { "Approach details." }
            }
        }

        snapshot(as: .pdf, named: "outline-generation") { document }
    }

    @Test
    func `articles of incorporation style`() throws {
        let document = try ISO.`32000`.Document(generateOutline: true) {
            WHATWG.HTML.Document {
                WHATWG.HTML.H1.Element { "Articles of Incorporation" }
                    .css.textAlign(.center)

                WHATWG.HTML.H2.Element { "Article I: Name" }
                WHATWG.HTML.Paragraph.Element { "The name of the corporation shall be Test Corp." }

                WHATWG.HTML.H2.Element { "Article II: Purpose" }
                WHATWG.HTML.Paragraph.Element { "The purpose of the corporation is to engage in any lawful activity." }

                WHATWG.HTML.H2.Element { "Article III: Capital Stock" }
                WHATWG.HTML.H3.Element { "Section 3.1: Authorized Shares" }
                WHATWG.HTML.Paragraph.Element { "The total number of shares shall be 10,000." }
                WHATWG.HTML.H3.Element { "Section 3.2: Par Value" }
                WHATWG.HTML.Paragraph.Element { "Each share shall have a par value of $0.01." }
                WHATWG.HTML.H3.Element { "Section 3.3: Classes of Stock" }
                WHATWG.HTML.Paragraph.Element { "There shall be two classes: Common and Preferred." }

                WHATWG.HTML.H2.Element { "Article IV: Registered Agent" }
                WHATWG.HTML.Paragraph.Element { "The registered agent shall be located at the principal office." }

                WHATWG.HTML.H2.Element { "Article V: Directors" }
                WHATWG.HTML.Paragraph.Element { "The initial board shall consist of three directors." }
            }
        }

        snapshot(as: .pdf, named: "articles-of-incorporation") { document }
    }

    @Test
    func `single H1 parent`() throws {
        let document = try ISO.`32000`.Document(generateOutline: true) {
            WHATWG.HTML.Document {
                WHATWG.HTML.H1.Element { "Main Document" }
                WHATWG.HTML.Paragraph.Element { "Introduction paragraph." }
                WHATWG.HTML.H3.Element { "Section 1" }
                WHATWG.HTML.Paragraph.Element { "Content for section 1." }
                WHATWG.HTML.H3.Element { "Section 2" }
                WHATWG.HTML.Paragraph.Element { "Content for section 2." }
                WHATWG.HTML.H3.Element { "Section 3" }
                WHATWG.HTML.Paragraph.Element { "Content for section 3." }
            }
        }

        snapshot(as: .pdf, named: "single-h1-parent") { document }
    }

    @Test
    func `multiple H1 parents`() throws {
        let document = try ISO.`32000`.Document(generateOutline: true) {
            WHATWG.HTML.Document {
                WHATWG.HTML.H1.Element { "First Chapter" }
                WHATWG.HTML.Paragraph.Element { "Content." }
                WHATWG.HTML.H3.Element { "First Section 1" }
                WHATWG.HTML.Paragraph.Element { "Content." }
                WHATWG.HTML.H3.Element { "First Section 2" }
                WHATWG.HTML.Paragraph.Element { "Content." }
                WHATWG.HTML.H1.Element { "Second Chapter" }
                WHATWG.HTML.Paragraph.Element { "Content." }
                WHATWG.HTML.H3.Element { "Second Section 1" }
                WHATWG.HTML.Paragraph.Element { "Content." }
                WHATWG.HTML.H3.Element { "Second Section 2" }
                WHATWG.HTML.Paragraph.Element { "Content." }
            }
        }

        snapshot(as: .pdf, named: "multiple-h1-parents") { document }
    }
}
