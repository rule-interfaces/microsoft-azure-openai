#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Form
    import JSON
    import Microsoft_Azure_OpenAI_Types_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("Microsoft.Azure.OpenAI.Encoded.Fields.shape", expected: 1) { Benchmark.consume(Microsoft.Azure.OpenAI.Encoded<Swift.Int64>.fields.shape) }
            do {
                var node = Form.Node.empty
                Self.record("Microsoft.Azure.OpenAI.Encoded.Fields.serialize(_:into:)", expected: 1) {
                    do { Benchmark.consume(try Microsoft.Azure.OpenAI.Encoded<Swift.Int64>.fields.serialize(Microsoft.Azure.OpenAI.Encoded(1), into: &node)) } catch {}
                }
            }
            do {
                let bytes = [Byte](utf8: "1")
                let coder = Microsoft.Azure.OpenAI.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                Self.record("Microsoft.Azure.OpenAI.Alternatives.parse(_:)", expected: 0) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Microsoft.Azure.OpenAI.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                let value = Swift.Int64(1)
                var buffer = Microsoft.Azure.OpenAI.Alternatives<Swift.Int64>.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Microsoft.Azure.OpenAI.Alternatives.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
        }
    }
#endif
