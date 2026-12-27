public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path.FineTuning.FineTuningJob.FineTuningCheckpoint {
    public struct Copy: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let fineTuningJobId: String
        package let fineTuningCheckpointId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.FineTuning.FineTuningJob.FineTuningCheckpoint {
    public var copy: Microsoft.Azure.OpenAI.Path.FineTuning.FineTuningJob.FineTuningCheckpoint.Copy {
        .init(contract: contract, fineTuningJobId: fineTuningJobId, fineTuningCheckpointId: fineTuningCheckpointId)
    }
}

extension Microsoft.Azure.OpenAI.Path.FineTuning.FineTuningJob.FineTuningCheckpoint.Copy {
    public func get() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.CopyModelResponse {
        try await self.contract.fineTuning.jobs.checkpoints.copy.get(
            fineTuningJobId: self.fineTuningJobId,
            fineTuningCheckpointId: self.fineTuningCheckpointId,
            MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.GetHeaders()
        ).body
    }

    public func create(
        _ headers: MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.CreateHeaders,
        _ request: MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.Create
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.CopyModelResponse {
        try await self.contract.fineTuning.jobs.checkpoints.copy.create(fineTuningJobId: self.fineTuningJobId, fineTuningCheckpointId: self.fineTuningCheckpointId, headers, request).body
    }

    public func getReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Reply.GetHeaders, Microsoft.Azure.OpenAI.CopyModelResponse>
    {
        try await self.contract.fineTuning.jobs.checkpoints.copy.get(
            fineTuningJobId: self.fineTuningJobId,
            fineTuningCheckpointId: self.fineTuningCheckpointId,
            MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.GetHeaders()
        )
    }

    public func createReply(
        _ headers: MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.CreateHeaders,
        _ request: MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.Create
    ) async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Reply.CreateHeaders, Microsoft.Azure.OpenAI.CopyModelResponse>
    {
        try await self.contract.fineTuning.jobs.checkpoints.copy.create(fineTuningJobId: self.fineTuningJobId, fineTuningCheckpointId: self.fineTuningCheckpointId, headers, request)
    }
}
