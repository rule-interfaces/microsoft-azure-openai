public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalJsonlFileContentSourceContent: Hashable, Sendable, JSON.Coded {
        public var item: JSON
        public var sample: JSON?

        public init(item: JSON, sample: JSON? = nil) {
            self.item = item
            self.sample = sample
        }
    }
}
