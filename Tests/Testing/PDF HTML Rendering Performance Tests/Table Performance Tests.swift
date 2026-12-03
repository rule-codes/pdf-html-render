import Byte
import HTML_Rendering
import PDF_Rendering
import Testing

@testable import PDF_HTML_Rendering

extension ISO.`32000` {
    #Tests
}

private func render<V: WHATWG.HTML.View>(_ view: V) throws(ISO.`32000`.Writer.Error) {
    let document: ISO.`32000`.Document
    do throws(ISO.`32000`.Context.Text.Error) {
        document = try ISO.`32000`.Document {
            WHATWG.HTML.Document { view }
        }
    } catch {
        Issue.record(error)
        return
    }
    _ = try [Byte](document)
}

extension ISO.`32000`.Test.Performance {

    @Test(.timed(iterations: 20, warmup: 3))
    func `simple table 5x10`() throws {
        try render(SimpleTable5x10())
    }

    @Test(.timed(iterations: 10, warmup: 2))
    func `simple table 10x50`() throws {
        try render(SimpleTable10x50())
    }

    @Test(.timed(iterations: 5, warmup: 1))
    func `simple table 10x100`() throws {
        try render(SimpleTable10x100())
    }

    @Test(.timed(iterations: 20, warmup: 3))
    func `simple table 10x1`() throws {
        try render(SimpleTable10x1())
    }

    @Test(.timed(iterations: 20, warmup: 3))
    func `simple table 10x2`() throws {
        try render(SimpleTable10x2())
    }

    @Test(.timed(iterations: 20, warmup: 3))
    func `simple table 10x5`() throws {
        try render(SimpleTable10x5())
    }

    @Test(.timed(iterations: 20, warmup: 3))
    func `simple table 10x10`() throws {
        try render(SimpleTable10x10())
    }

    @Test(.timed(iterations: 10, warmup: 2))
    func `simple table 10x25`() throws {
        try render(SimpleTable10x25())
    }

    @Test(.timed(iterations: 10, warmup: 2))
    func `table with rowspan 30 rows`() throws {
        try render(RowspanTable30())
    }

    @Test(.timed(iterations: 5, warmup: 1))
    func `complex table mixed spans`() throws {
        try render(ComplexTable30())
    }

    @Test(.timed(iterations: 500, warmup: 50))
    func `throughput single table 5x10`() throws {
        try render(SimpleTable5x10())
    }

    @Test(.timed(iterations: 10, warmup: 2))
    func `simple table 5x30`() throws {
        try render(SimpleTable5x30())
    }
}

private struct SimpleTable5x10: WHATWG.HTML.View {
    var body: some WHATWG.HTML.View {
        WHATWG.HTML.Table.Element {
            WHATWG.HTML.TableHead.Element {
                WHATWG.HTML.TableRow.Element {
                    WHATWG.HTML.TableHeader.Element { "H1" }
                    WHATWG.HTML.TableHeader.Element { "H2" }
                    WHATWG.HTML.TableHeader.Element { "H3" }
                    WHATWG.HTML.TableHeader.Element { "H4" }
                    WHATWG.HTML.TableHeader.Element { "H5" }
                }
            }
            WHATWG.HTML.TableBody.Element {
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
            }
        }
    }
}

private struct Row5: WHATWG.HTML.View {
    var body: some WHATWG.HTML.View {
        WHATWG.HTML.TableRow.Element {
            WHATWG.HTML.TableDataCell.Element { "C1" }
            WHATWG.HTML.TableDataCell.Element { "C2" }
            WHATWG.HTML.TableDataCell.Element { "C3" }
            WHATWG.HTML.TableDataCell.Element { "C4" }
            WHATWG.HTML.TableDataCell.Element { "C5" }
        }
    }
}

private struct Row10: WHATWG.HTML.View {
    var body: some WHATWG.HTML.View {
        WHATWG.HTML.TableRow.Element {
            WHATWG.HTML.TableDataCell.Element { "C1" }
            WHATWG.HTML.TableDataCell.Element { "C2" }
            WHATWG.HTML.TableDataCell.Element { "C3" }
            WHATWG.HTML.TableDataCell.Element { "C4" }
            WHATWG.HTML.TableDataCell.Element { "C5" }
            WHATWG.HTML.TableDataCell.Element { "C6" }
            WHATWG.HTML.TableDataCell.Element { "C7" }
            WHATWG.HTML.TableDataCell.Element { "C8" }
            WHATWG.HTML.TableDataCell.Element { "C9" }
            WHATWG.HTML.TableDataCell.Element { "C10" }
        }
    }
}

private struct Header10: WHATWG.HTML.View {
    var body: some WHATWG.HTML.View {
        WHATWG.HTML.TableRow.Element {
            WHATWG.HTML.TableHeader.Element { "H1" }
            WHATWG.HTML.TableHeader.Element { "H2" }
            WHATWG.HTML.TableHeader.Element { "H3" }
            WHATWG.HTML.TableHeader.Element { "H4" }
            WHATWG.HTML.TableHeader.Element { "H5" }
            WHATWG.HTML.TableHeader.Element { "H6" }
            WHATWG.HTML.TableHeader.Element { "H7" }
            WHATWG.HTML.TableHeader.Element { "H8" }
            WHATWG.HTML.TableHeader.Element { "H9" }
            WHATWG.HTML.TableHeader.Element { "H10" }
        }
    }
}

private struct Rows10x10: WHATWG.HTML.View {
    var body: some WHATWG.HTML.View {
        Row10()
        Row10()
        Row10()
        Row10()
        Row10()
        Row10()
        Row10()
        Row10()
        Row10()
        Row10()
    }
}

private struct SimpleTable10x1: WHATWG.HTML.View {
    var body: some WHATWG.HTML.View {
        WHATWG.HTML.Table.Element {
            WHATWG.HTML.TableHead.Element { Header10() }
            WHATWG.HTML.TableBody.Element { Row10() }
        }
    }
}

private struct SimpleTable10x2: WHATWG.HTML.View {
    var body: some WHATWG.HTML.View {
        WHATWG.HTML.Table.Element {
            WHATWG.HTML.TableHead.Element { Header10() }
            WHATWG.HTML.TableBody.Element {
                Row10()
                Row10()
            }
        }
    }
}

private struct SimpleTable10x5: WHATWG.HTML.View {
    var body: some WHATWG.HTML.View {
        WHATWG.HTML.Table.Element {
            WHATWG.HTML.TableHead.Element { Header10() }
            WHATWG.HTML.TableBody.Element {
                Row10()
                Row10()
                Row10()
                Row10()
                Row10()
            }
        }
    }
}

private struct SimpleTable10x10: WHATWG.HTML.View {
    var body: some WHATWG.HTML.View {
        WHATWG.HTML.Table.Element {
            WHATWG.HTML.TableHead.Element { Header10() }
            WHATWG.HTML.TableBody.Element { Rows10x10() }
        }
    }
}

private struct SimpleTable10x25: WHATWG.HTML.View {
    var body: some WHATWG.HTML.View {
        WHATWG.HTML.Table.Element {
            WHATWG.HTML.TableHead.Element { Header10() }
            WHATWG.HTML.TableBody.Element {
                Rows10x10()
                Rows10x10()
                Row10()
                Row10()
                Row10()
                Row10()
                Row10()
            }
        }
    }
}

private struct SimpleTable10x50: WHATWG.HTML.View {
    var body: some WHATWG.HTML.View {
        WHATWG.HTML.Table.Element {
            WHATWG.HTML.TableHead.Element { Header10() }
            WHATWG.HTML.TableBody.Element {
                Rows10x10()
                Rows10x10()
                Rows10x10()
                Rows10x10()
                Rows10x10()
            }
        }
    }
}

private struct SimpleTable10x100: WHATWG.HTML.View {
    var body: some WHATWG.HTML.View {
        WHATWG.HTML.Table.Element {
            WHATWG.HTML.TableHead.Element { Header10() }
            WHATWG.HTML.TableBody.Element {
                Rows10x10()
                Rows10x10()
                Rows10x10()
                Rows10x10()
                Rows10x10()
                Rows10x10()
                Rows10x10()
                Rows10x10()
                Rows10x10()
                Rows10x10()
            }
        }
    }
}

private struct SimpleTable5x30: WHATWG.HTML.View {
    var body: some WHATWG.HTML.View {
        WHATWG.HTML.Table.Element {
            WHATWG.HTML.TableHead.Element {
                WHATWG.HTML.TableRow.Element {
                    WHATWG.HTML.TableHeader.Element { "H1" }
                    WHATWG.HTML.TableHeader.Element { "H2" }
                    WHATWG.HTML.TableHeader.Element { "H3" }
                    WHATWG.HTML.TableHeader.Element { "H4" }
                    WHATWG.HTML.TableHeader.Element { "H5" }
                }
            }
            WHATWG.HTML.TableBody.Element {
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
                Row5()
            }
        }
    }
}

private struct RowspanGroup: WHATWG.HTML.View {
    var body: some WHATWG.HTML.View {
        WHATWG.HTML.TableRow.Element {
            WHATWG.HTML.TableHeader.Element(rowspan: 3) { "Group" }
            WHATWG.HTML.TableDataCell.Element { "Item 1" }
            WHATWG.HTML.TableDataCell.Element { "100" }
        }
        WHATWG.HTML.TableRow.Element {
            WHATWG.HTML.TableDataCell.Element { "Item 2" }
            WHATWG.HTML.TableDataCell.Element { "200" }
        }
        WHATWG.HTML.TableRow.Element {
            WHATWG.HTML.TableDataCell.Element { "Item 3" }
            WHATWG.HTML.TableDataCell.Element { "300" }
        }
    }
}

private struct RowspanTable30: WHATWG.HTML.View {
    var body: some WHATWG.HTML.View {
        WHATWG.HTML.Table.Element {
            WHATWG.HTML.TableHead.Element {
                WHATWG.HTML.TableRow.Element {
                    WHATWG.HTML.TableHeader.Element { "Category" }
                    WHATWG.HTML.TableHeader.Element { "Item" }
                    WHATWG.HTML.TableHeader.Element { "Value" }
                }
            }
            WHATWG.HTML.TableBody.Element {
                RowspanGroup()
                RowspanGroup()
                RowspanGroup()
                RowspanGroup()
                RowspanGroup()
                RowspanGroup()
                RowspanGroup()
                RowspanGroup()
                RowspanGroup()
                RowspanGroup()
            }
        }
    }
}

private struct ComplexGroup: WHATWG.HTML.View {
    var body: some WHATWG.HTML.View {
        WHATWG.HTML.TableRow.Element {
            WHATWG.HTML.TableHeader.Element(rowspan: 3) { "Group" }
            WHATWG.HTML.TableDataCell.Element { "Sub A" }
            WHATWG.HTML.TableDataCell.Element { "Val A" }
            WHATWG.HTML.TableDataCell.Element { "OK" }
        }
        WHATWG.HTML.TableRow.Element {
            WHATWG.HTML.TableDataCell.Element { "Sub B" }
            WHATWG.HTML.TableDataCell.Element { "Val B" }
            WHATWG.HTML.TableDataCell.Element { "OK" }
        }
        WHATWG.HTML.TableRow.Element {
            WHATWG.HTML.TableDataCell.Element(colspan: 2) { "Combined" }
            WHATWG.HTML.TableDataCell.Element { "OK" }
        }
    }
}

private struct ComplexTable30: WHATWG.HTML.View {
    var body: some WHATWG.HTML.View {
        WHATWG.HTML.Table.Element {
            WHATWG.HTML.TableHead.Element {
                WHATWG.HTML.TableRow.Element {
                    WHATWG.HTML.TableHeader.Element { "Category" }
                    WHATWG.HTML.TableHeader.Element(colspan: 2) { "Details" }
                    WHATWG.HTML.TableHeader.Element { "Status" }
                }
            }
            WHATWG.HTML.TableBody.Element {
                ComplexGroup()
                ComplexGroup()
                ComplexGroup()
                ComplexGroup()
                ComplexGroup()
                ComplexGroup()
                ComplexGroup()
                ComplexGroup()
                ComplexGroup()
                ComplexGroup()
            }
            WHATWG.HTML.TableFoot.Element {
                WHATWG.HTML.TableRow.Element {
                    WHATWG.HTML.TableDataCell.Element(colspan: 4) { "Total: 30 items" }
                }
            }
        }
    }
}
