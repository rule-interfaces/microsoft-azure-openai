public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentFilterResultOffsets: Hashable, Sendable, JSON.Coded {
        public var startOffset: Int32
        public var endOffset: Int32
        public var checkOffset: Int32

        public init(startOffset: Int32, endOffset: Int32, checkOffset: Int32) {
            self.startOffset = startOffset
            self.endOffset = endOffset
            self.checkOffset = checkOffset
        }
    }
}
