public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsToolCallsFunctionObjectFunction: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var arguments: String
        public var output: String?

        public init(name: String, arguments: String, output: String? = nil) {
            self.name = name
            self.arguments = arguments
            self.output = output
        }
    }
}
