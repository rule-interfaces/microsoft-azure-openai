public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentFilterCompletionTextSpan: Hashable, Sendable, JSON.Coded {
        public var completionStartOffset: Int32
        public var completionEndOffset: Int32

        public init(completionStartOffset: Int32, completionEndOffset: Int32) {
            self.completionStartOffset = completionStartOffset
            self.completionEndOffset = completionEndOffset
        }
    }
}
