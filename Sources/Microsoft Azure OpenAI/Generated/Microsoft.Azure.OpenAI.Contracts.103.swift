public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path.Thread.Run {
    public struct Steps: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let threadId: String
        package let runId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.Thread.Run {
    public var steps: Microsoft.Azure.OpenAI.Path.Thread.Run.Steps { .init(contract: contract, threadId: threadId, runId: runId) }
}

extension Microsoft.Azure.OpenAI.Path.Thread.Run.Steps {
    public func list(
        limit: Int64? = nil,
        order: MicrosoftAzureOpenAIContracts.API.Threads.Runs.Steps.Request.ListQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ListRunStepsResponse {
        try await self.contract.threads.runs.steps.list(
            threadId: self.threadId,
            runId: self.runId,
            MicrosoftAzureOpenAIContracts.API.Threads.Runs.Steps.Request.ListQuery(limit: limit, order: order, after: after, before: before)
        )
    }
}
