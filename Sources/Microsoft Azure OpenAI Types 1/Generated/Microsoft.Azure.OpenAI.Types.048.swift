public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextManagementParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var compactThreshold: Int64?

        public init(type: String, compactThreshold: Int64? = nil) {
            self.type = type
            self.compactThreshold = compactThreshold
        }
    }
}
