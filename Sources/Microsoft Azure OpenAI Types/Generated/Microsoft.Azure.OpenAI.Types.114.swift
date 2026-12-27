public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunGraderResponseMetadata: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var errors: Microsoft.Azure.OpenAI.RunGraderResponseMetadataErrors
        public var executionTime: Double
        public var scores: JSON
        public var tokenUsage: Int64?
        public var sampledModelName: String?

        public init(
            name: String,
            type: String,
            errors: Microsoft.Azure.OpenAI.RunGraderResponseMetadataErrors,
            executionTime: Double,
            scores: JSON,
            tokenUsage: Int64? = nil,
            sampledModelName: String? = nil
        ) {
            self.name = name
            self.type = type
            self.errors = errors
            self.executionTime = executionTime
            self.scores = scores
            self.tokenUsage = tokenUsage
            self.sampledModelName = sampledModelName
        }
    }
}
