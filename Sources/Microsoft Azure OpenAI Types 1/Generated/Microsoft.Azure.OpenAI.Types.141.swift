public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenLimits: Hashable, Sendable, JSON.Coded {
        public var postInstructions: Int64?

        public init(postInstructions: Int64? = nil) {
            self.postInstructions = postInstructions
        }
    }
}
