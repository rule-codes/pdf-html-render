import HTML_Rendering
import PDF_HTML_Rendering
import PDF_Rendering
import Test_Snapshot
import Testing
import Tests_Inline_Snapshot

@Suite
struct `Rowspan Snapshot Tests` {
}

extension `Rowspan Snapshot Tests` {
    @Suite struct Snapshot {}
}

extension RowspanSnapshotTests.Snapshot {
    @Test
    func `minimal rowspan`() throws {
        let document = try ISO.`32000`.Document {
            WHATWG.HTML.Document {
                WHATWG.HTML.Table.Element {
                    WHATWG.HTML.TableBody.Element {
                        WHATWG.HTML.TableRow.Element {
                            WHATWG.HTML.TableHeader.Element(rowspan: 2) { "Spanning" }
                            WHATWG.HTML.TableDataCell.Element { "Row 1 Data" }
                        }
                        WHATWG.HTML.TableRow.Element {
                            WHATWG.HTML.TableDataCell.Element { "Row 2 Data" }
                        }
                    }
                }
            }
        }

        snapshot(as: .pdf, named: "rowspan-minimal") { document }
    }

    @Test
    func `multiple rowspan cells`() throws {
        let document = try ISO.`32000`.Document {
            WHATWG.HTML.Document {
                WHATWG.HTML.Table.Element {
                    WHATWG.HTML.TableHead.Element {
                        WHATWG.HTML.TableRow.Element {
                            WHATWG.HTML.TableHeader.Element { "Category" }
                            WHATWG.HTML.TableHeader.Element { "Item" }
                            WHATWG.HTML.TableHeader.Element { "Value" }
                        }
                    }
                    WHATWG.HTML.TableBody.Element {
                        WHATWG.HTML.TableRow.Element {
                            WHATWG.HTML.TableHeader.Element(rowspan: 2) { "Group A" }
                            WHATWG.HTML.TableDataCell.Element { "Item 1" }
                            WHATWG.HTML.TableDataCell.Element { "100" }
                        }
                        WHATWG.HTML.TableRow.Element {
                            WHATWG.HTML.TableDataCell.Element { "Item 2" }
                            WHATWG.HTML.TableDataCell.Element { "200" }
                        }
                        WHATWG.HTML.TableRow.Element {
                            WHATWG.HTML.TableHeader.Element(rowspan: 3) { "Group B" }
                            WHATWG.HTML.TableDataCell.Element { "Item 3" }
                            WHATWG.HTML.TableDataCell.Element { "300" }
                        }
                        WHATWG.HTML.TableRow.Element {
                            WHATWG.HTML.TableDataCell.Element { "Item 4" }
                            WHATWG.HTML.TableDataCell.Element { "400" }
                        }
                        WHATWG.HTML.TableRow.Element {
                            WHATWG.HTML.TableDataCell.Element { "Item 5" }
                            WHATWG.HTML.TableDataCell.Element { "500" }
                        }
                    }
                }
            }
        }

        snapshot(as: .pdf, named: "rowspan-multiple") { document }
    }

    @Test
    func `table without rowspan`() throws {
        let document = try ISO.`32000`.Document {
            WHATWG.HTML.Document {
                WHATWG.HTML.Table.Element {
                    WHATWG.HTML.TableBody.Element {
                        WHATWG.HTML.TableRow.Element {
                            WHATWG.HTML.TableHeader.Element { "Header 1" }
                            WHATWG.HTML.TableHeader.Element { "Header 2" }
                        }
                        WHATWG.HTML.TableRow.Element {
                            WHATWG.HTML.TableDataCell.Element { "Data 1" }
                            WHATWG.HTML.TableDataCell.Element { "Data 2" }
                        }
                    }
                }
            }
        }

        snapshot(as: .pdf, named: "rowspan-control") { document }
    }

    @Test
    func `complex rowspan with colspan and tfoot`() throws {
        let document = try ISO.`32000`.Document {
            WHATWG.HTML.Document {
                WHATWG.HTML.Table.Element {
                    WHATWG.HTML.TableHead.Element {
                        WHATWG.HTML.TableRow.Element {
                            WHATWG.HTML.TableHeader.Element { "Category" }
                            WHATWG.HTML.TableHeader.Element(colspan: 2) { "Details" }
                            WHATWG.HTML.TableHeader.Element { "Status" }
                        }
                    }
                    WHATWG.HTML.TableBody.Element {
                        WHATWG.HTML.TableRow.Element {
                            WHATWG.HTML.TableHeader.Element(rowspan: 2) { "Rendering" }
                            WHATWG.HTML.TableDataCell.Element { "Tables" }
                            WHATWG.HTML.TableDataCell.Element { "Full support" }
                            WHATWG.HTML.TableDataCell.Element { "OK" }
                        }
                        WHATWG.HTML.TableRow.Element {
                            WHATWG.HTML.TableDataCell.Element { "Lists" }
                            WHATWG.HTML.TableDataCell.Element { "Full support" }
                            WHATWG.HTML.TableDataCell.Element { "OK" }
                        }
                        WHATWG.HTML.TableRow.Element {
                            WHATWG.HTML.TableHeader.Element(rowspan: 3) { "Typography" }
                            WHATWG.HTML.TableDataCell.Element { "Headings" }
                            WHATWG.HTML.TableDataCell.Element { "H1-H6" }
                            WHATWG.HTML.TableDataCell.Element { "OK" }
                        }
                        WHATWG.HTML.TableRow.Element {
                            WHATWG.HTML.TableDataCell.Element { "Inline styles" }
                            WHATWG.HTML.TableDataCell.Element { "Bold, italic" }
                            WHATWG.HTML.TableDataCell.Element { "OK" }
                        }
                        WHATWG.HTML.TableRow.Element {
                            WHATWG.HTML.TableDataCell.Element { "Links" }
                            WHATWG.HTML.TableDataCell.Element { "Clickable" }
                            WHATWG.HTML.TableDataCell.Element { "OK" }
                        }
                    }
                    WHATWG.HTML.TableFoot.Element {
                        WHATWG.HTML.TableRow.Element {
                            WHATWG.HTML.TableDataCell.Element(colspan: 4) { "All features implemented" }
                        }
                    }
                }
            }
        }

        snapshot(as: .pdf, named: "rowspan-complex") { document }
    }
}
