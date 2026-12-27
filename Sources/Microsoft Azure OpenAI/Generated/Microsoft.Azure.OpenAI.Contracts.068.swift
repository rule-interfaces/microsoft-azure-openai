public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path.FineTuning.FineTuningJob {
    public struct FineTuningCheckpoint: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let fineTuningJobId: String
        package let fineTuningCheckpointId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.FineTuning.FineTuningJob {
    public func fineTuningCheckpoint(_ fineTuningCheckpointId: String) -> Microsoft.Azure.OpenAI.Path.FineTuning.FineTuningJob.FineTuningCheckpoint {
        .init(contract: contract, fineTuningJobId: fineTuningJobId, fineTuningCheckpointId: fineTuningCheckpointId)
    }
}
