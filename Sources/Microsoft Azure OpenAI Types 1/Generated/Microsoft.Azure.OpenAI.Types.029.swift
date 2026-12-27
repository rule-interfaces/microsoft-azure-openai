import Coder_Macros
public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CopyModelResponse: Hashable, Sendable, JSON.Coded {
        @Named("checkpointedModelName")
        public var checkpointedModelName: String
        @Named("fineTuningJobId")
        public var fineTuningJobId: String
        @Named("copiedAccountDetails")
        public var copiedAccountDetails: [Microsoft.Azure.OpenAI.CopiedAccountDetails]

        public init(checkpointedModelName: String, fineTuningJobId: String, copiedAccountDetails: [Microsoft.Azure.OpenAI.CopiedAccountDetails]) {
            self.checkpointedModelName = checkpointedModelName
            self.fineTuningJobId = fineTuningJobId
            self.copiedAccountDetails = copiedAccountDetails
        }
    }
}
