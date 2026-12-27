#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Form
    import JSON
    import Microsoft_Azure_OpenAI_Types_1
    import Testing

    extension Allocations {
        @Test
        func `Shape of a value written as JSON`() {
            let fields = Microsoft.Azure.OpenAI.Encoded<Microsoft.Azure.OpenAI.ErrorDetail>.fields
            // CEILING: the shape of a text is an indirect enumeration, built in a box.
            Self.record("Microsoft.Azure.OpenAI.Encoded.Fields.shape", expected: 1) {
                Benchmark.consume(fields.shape)
            }
        }

        @Test
        func `Writing a value as JSON into a form`() {
            let fields = Microsoft.Azure.OpenAI.Encoded<Microsoft.Azure.OpenAI.ErrorDetail>.fields
            let value = Microsoft.Azure.OpenAI.Encoded(Microsoft.Azure.OpenAI.ErrorDetail(message: "m"))
            // CEILING: the JSON value, its bytes and the text of the form node.
            Self.record("Microsoft.Azure.OpenAI.Encoded.Fields.serialize(_:into:)", expected: 4) {
                var node = Form.Node.value("")
                do throws(Form.Error) {
                    try fields.serialize(value, into: &node)
                } catch {}
                Benchmark.consume(node)
            }
        }

        @Test
        func `Reading a choice written in JSON`() {
            let choice = Microsoft.Azure.OpenAI.Alternatives<Bool>(read: { _ in true }, write: { _ in JSON.null })
            let bytes: [Byte] = "null".utf8.map { Byte($0) }
            Self.record("Microsoft.Azure.OpenAI.Alternatives.parse(_:)", expected: 0) {
                do throws(JSON.Error) {
                    Benchmark.consume(try choice.parse(bytes.span))
                } catch {}
            }
        }
    }
#endif
