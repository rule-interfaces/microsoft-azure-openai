public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunGraderResponse: Hashable, Sendable, JSON.Coded {
        public var reward: Double
        public var metadata: Microsoft.Azure.OpenAI.RunGraderResponseMetadata
        public var subRewards: JSON
        public var modelGraderTokenUsagePerModel: JSON

        public init(reward: Double, metadata: Microsoft.Azure.OpenAI.RunGraderResponseMetadata, subRewards: JSON, modelGraderTokenUsagePerModel: JSON) {
            self.reward = reward
            self.metadata = metadata
            self.subRewards = subRewards
            self.modelGraderTokenUsagePerModel = modelGraderTokenUsagePerModel
        }
    }
}
