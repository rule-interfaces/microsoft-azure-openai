public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path.FineTuning.FineTuningJob {
    public struct Checkpoints: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let fineTuningJobId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.FineTuning.FineTuningJob {
    public var checkpoints: Microsoft.Azure.OpenAI.Path.FineTuning.FineTuningJob.Checkpoints { .init(contract: contract, fineTuningJobId: fineTuningJobId) }
}

extension Microsoft.Azure.OpenAI.Path.FineTuning.FineTuningJob.Checkpoints {
    public func list(after: String? = nil, limit: Int32? = nil) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ListFineTuningJobCheckpointsResponse {
        try await self.contract.fineTuning.jobs.checkpoints.list(
            fineTuningJobId: self.fineTuningJobId,
            MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Request.ListQuery(after: after, limit: limit)
        ).body
    }

    public func listReply(
        after: String? = nil,
        limit: Int32? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Reply.ListHeaders, Microsoft.Azure.OpenAI.ListFineTuningJobCheckpointsResponse>
    {
        try await self.contract.fineTuning.jobs.checkpoints.list(
            fineTuningJobId: self.fineTuningJobId,
            MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Request.ListQuery(after: after, limit: limit)
        )
    }
}
