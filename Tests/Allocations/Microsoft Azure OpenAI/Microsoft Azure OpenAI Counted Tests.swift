#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Form
    import Microsoft_Azure_OpenAI
    import Testing

    extension Allocations {
        @Test
        func `Shape of a list joined by commas`() {
            let fields = Microsoft.Azure.OpenAI.Joined<Swift.String>.fields
            // CEILING: the shape is an indirect enumeration that names the element's shape, so it is built in boxes.
            Self.record("Microsoft.Azure.OpenAI.Joined.Fields.shape", expected: 8) {
                Benchmark.consume(fields.shape)
            }
        }
    }
#endif
