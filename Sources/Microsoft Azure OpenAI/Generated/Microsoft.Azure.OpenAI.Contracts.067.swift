public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path.FineTuning.FineTuningJob {
    public struct Events: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let fineTuningJobId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.FineTuning.FineTuningJob {
    public var events: Microsoft.Azure.OpenAI.Path.FineTuning.FineTuningJob.Events { .init(contract: contract, fineTuningJobId: fineTuningJobId) }
}

extension Microsoft.Azure.OpenAI.Path.FineTuning.FineTuningJob.Events {
    public func list(after: String? = nil, limit: Int32? = nil) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ListFineTuningJobEventsResponse {
        try await self.contract.fineTuning.jobs.events.list(
            fineTuningJobId: self.fineTuningJobId,
            MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Events.Request.ListQuery(after: after, limit: limit)
        ).body
    }

    public func listReply(
        after: String? = nil,
        limit: Int32? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Events.Reply.ListHeaders, Microsoft.Azure.OpenAI.ListFineTuningJobEventsResponse>
    {
        try await self.contract.fineTuning.jobs.events.list(
            fineTuningJobId: self.fineTuningJobId,
            MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Events.Request.ListQuery(after: after, limit: limit)
        )
    }
}
