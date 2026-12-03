import Binary
import Byte
import Foundation
import HTML_Rendering
import Ownership
import Renderer
import Renderer_Document
import Testing

@testable import PDF_HTML_Rendering

enum `StyleBlockInterception Tests` {}

extension `StyleBlockInterception Tests` {
    @Suite
    struct `Style Block Interception Tests` {

        @Test
        func `style text captures to collectedStyleBlocks; not rendered as visible text`() throws {
            let doc = WHATWG.HTML.Document {
                WHATWG.HTML.Tag.Element(tag: "div") { WHATWG.HTML.Text("BODY_CONTENT_MARKER") }
            } head: {
                WHATWG.HTML.Tag.Element(tag: "style") { WHATWG.HTML.Text("html { line-height: 1.5 }") }
            }

            let state = Ownership.Mutable(ISO.`32000`.HTML.prepareContext(configuration: .init()))
            var renderCtx = Renderer.Document.Context.pdfHTML(state: state)
            renderCtx.render(doc)
            _ = try ISO.`32000`.HTML.finalizeRendering(context: &state.value)

            #expect(state.value.collectedStyleBlocks.count == 1)
            #expect(state.value.collectedStyleBlocks.first?.contains("line-height: 1.5") == true)

            #expect(state.value.insideStyleBlock == false)
            #expect(state.value.currentStyleBlockBuffer.isEmpty)

            let pageBytes = Array(state.value.pdf.pages.flatMap { $0.contents }.flatMap { $0.data })
            let pageString = String(decoding: pageBytes, as: UTF8.self)
            #expect(
                !pageString.contains("line-height"),
                "CSS text must not appear in PDF content stream"
            )
            #expect(
                !pageString.contains("html {"),
                "CSS rule syntax must not appear in PDF content stream"
            )

            #expect(pageString.contains("BODY_CONTENT_MARKER"))
        }

        @Test
        func `title text silently suppressed; body content unaffected`() throws {
            let doc = WHATWG.HTML.Document {
                WHATWG.HTML.Tag.Element(tag: "div") { WHATWG.HTML.Text("VISIBLE_BODY") }
            } head: {
                WHATWG.HTML.Tag.Element(tag: "title") { WHATWG.HTML.Text("INVISIBLE_TITLE") }
            }

            let state = Ownership.Mutable(ISO.`32000`.HTML.prepareContext(configuration: .init()))
            var renderCtx = Renderer.Document.Context.pdfHTML(state: state)
            renderCtx.render(doc)
            _ = try ISO.`32000`.HTML.finalizeRendering(context: &state.value)

            #expect(state.value.insideTitleBlock == false)

            let pageBytes = Array(state.value.pdf.pages.flatMap { $0.contents }.flatMap { $0.data })
            let pageString = String(decoding: pageBytes, as: UTF8.self)
            #expect(
                !pageString.contains("INVISIBLE_TITLE"),
                "title text must not appear in PDF content stream"
            )
            #expect(pageString.contains("VISIBLE_BODY"))
        }

        @Test
        func `multiple style blocks preserve source order in collectedStyleBlocks`() throws {
            let doc = WHATWG.HTML.Document {
                WHATWG.HTML.Tag.Element(tag: "div") { WHATWG.HTML.Text("body") }
            } head: {
                WHATWG.HTML.Tag.Element(tag: "style") { WHATWG.HTML.Text("FIRST_RULE") }
                WHATWG.HTML.Tag.Element(tag: "style") { WHATWG.HTML.Text("SECOND_RULE") }
            }

            let state = Ownership.Mutable(ISO.`32000`.HTML.prepareContext(configuration: .init()))
            var renderCtx = Renderer.Document.Context.pdfHTML(state: state)
            renderCtx.render(doc)
            _ = try ISO.`32000`.HTML.finalizeRendering(context: &state.value)

            #expect(state.value.collectedStyleBlocks.count == 2)
            #expect(state.value.collectedStyleBlocks[0] == "FIRST_RULE")
            #expect(state.value.collectedStyleBlocks[1] == "SECOND_RULE")
        }
    }
}
