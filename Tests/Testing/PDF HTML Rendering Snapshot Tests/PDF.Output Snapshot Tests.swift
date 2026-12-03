import HTML_Rendering
import PDF_HTML_Rendering
import PDF_Rendering
import Test_Snapshot
import Testing
import Tests_Inline_Snapshot

enum `PDF.Output Snapshot Tests` {}

extension `PDF.Output Snapshot Tests` {
    @Suite
    struct `PDFOutput Snapshot Tests` {
    }
}

extension `PDF.Output Snapshot Tests`.`PDFOutput Snapshot Tests` {
    @Suite struct Snapshot {}
}

extension PDFOutputSnapshotTests.Snapshot {
    @Test
    func `basic HTML`() throws {
        struct SampleDocument: WHATWG.HTML.View {
            var body: some WHATWG.HTML.View {
                WHATWG.HTML.ContentDivision.Element {
                    WHATWG.HTML.H1.Element { "HTML to PDF Test Document" }
                    WHATWG.HTML.Paragraph.Element { "This document demonstrates basic HTML to PDF rendering." }

                    WHATWG.HTML.H2.Element { "Text Formatting" }
                    WHATWG.HTML.Paragraph.Element {
                        "Normal text with "
                        WHATWG.HTML.StrongImportance.Element { "bold" }
                        " and "
                        WHATWG.HTML.Emphasis.Element { "italic" }
                        " formatting."
                    }

                    WHATWG.HTML.H2.Element { "Lists" }
                    WHATWG.HTML.UnorderedList.Element {
                        WHATWG.HTML.ListItem.Element { "First item" }
                        WHATWG.HTML.ListItem.Element { "Second item" }
                        WHATWG.HTML.ListItem.Element { "Third item" }
                    }

                    WHATWG.HTML.H2.Element { "Ordered List" }
                    WHATWG.HTML.OrderedList.Element {
                        WHATWG.HTML.ListItem.Element { "Step one" }
                        WHATWG.HTML.ListItem.Element { "Step two" }
                        WHATWG.HTML.ListItem.Element { "Step three" }
                    }
                }
            }
        }

        let document = try ISO.`32000`.Document {
            WHATWG.HTML.Document { SampleDocument() }
        }

        snapshot(as: .pdf, named: "basic-html") { document }
    }

    @Test
    func `table`() throws {
        struct TableDocument: WHATWG.HTML.View {
            var body: some WHATWG.HTML.View {
                WHATWG.HTML.ContentDivision.Element {
                    WHATWG.HTML.H1.Element { "Table Test" }
                    WHATWG.HTML.Table.Element {
                        WHATWG.HTML.TableHead.Element {
                            WHATWG.HTML.TableRow.Element {
                                WHATWG.HTML.TableHeader.Element { "Name" }
                                WHATWG.HTML.TableHeader.Element { "Age" }
                                WHATWG.HTML.TableHeader.Element { "City" }
                            }
                        }
                        WHATWG.HTML.TableBody.Element {
                            WHATWG.HTML.TableRow.Element {
                                WHATWG.HTML.TableDataCell.Element { "Alice" }
                                WHATWG.HTML.TableDataCell.Element { "30" }
                                WHATWG.HTML.TableDataCell.Element { "New York" }
                            }
                            WHATWG.HTML.TableRow.Element {
                                WHATWG.HTML.TableDataCell.Element { "Bob" }
                                WHATWG.HTML.TableDataCell.Element { "25" }
                                WHATWG.HTML.TableDataCell.Element { "Los Angeles" }
                            }
                            WHATWG.HTML.TableRow.Element {
                                WHATWG.HTML.TableDataCell.Element { "Charlie" }
                                WHATWG.HTML.TableDataCell.Element { "35" }
                                WHATWG.HTML.TableDataCell.Element { "Chicago" }
                            }
                        }
                    }
                }
            }
        }

        let document = try ISO.`32000`.Document {
            WHATWG.HTML.Document { TableDocument() }
        }

        snapshot(as: .pdf, named: "table") { document }
    }

    @Test
    func `multi-page`() throws {
        struct MultiPageDocument: WHATWG.HTML.View {
            var body: some WHATWG.HTML.View {
                WHATWG.HTML.ContentDivision.Element {
                    WHATWG.HTML.H1.Element { "Multi-Page Document" }
                    (1...30).forEach { i in
                        WHATWG.HTML.Paragraph.Element {
                            "Paragraph \(i): This is some sample content that helps fill the page. When enough paragraphs accumulate, the content will flow onto subsequent pages. This tests the page break handling in the HTML to PDF renderer."
                        }
                    }
                }
            }
        }

        let document = try ISO.`32000`.Document {
            WHATWG.HTML.Document { MultiPageDocument() }
        }

        snapshot(as: .pdf, named: "multi-page") { document }
    }

    @Test
    func `styled HTML`() throws {
        struct StyledDocument: WHATWG.HTML.View {
            var body: some WHATWG.HTML.View {
                WHATWG.HTML.ContentDivision.Element {
                    WHATWG.HTML.H1.Element { "Styled Document" }
                        .css.color(.hex("#333"))
                    WHATWG.HTML.Paragraph.Element { "This paragraph has custom styling applied." }
                        .css.padding(.px(10)).backgroundColor(.hex("#f0f0f0"))
                    WHATWG.HTML.ContentDivision.Element {
                        WHATWG.HTML.Paragraph.Element { "Box with border" }
                    }
                    .css.padding(.px(20)).margin(.px(10))
                }
            }
        }

        let document = try ISO.`32000`.Document {
            WHATWG.HTML.Document { StyledDocument() }
        }

        snapshot(as: .pdf, named: "styled-html") { document }
    }
}
