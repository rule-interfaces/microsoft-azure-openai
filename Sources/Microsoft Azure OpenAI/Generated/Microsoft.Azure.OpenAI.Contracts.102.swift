public import JSON
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path.Thread {
    public struct Run: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let threadId: String
        package let runId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.Thread {
    public func run(_ runId: String) -> Microsoft.Azure.OpenAI.Path.Thread.Run { .init(contract: contract, threadId: threadId, runId: runId) }
}

extension Microsoft.Azure.OpenAI.Path.Thread.Run {
    public func get() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.RunObject { try await self.contract.threads.runs.get(threadId: self.threadId, runId: self.runId) }

    public func update(metadata: JSON? = nil) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.RunObject {
        try await self.contract.threads.runs.update(threadId: self.threadId, runId: self.runId, MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.Update(metadata: metadata))
    }

    public func cancel() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.RunObject { try await self.contract.threads.runs.cancel(threadId: self.threadId, runId: self.runId) }

    public func submitToolOutputs(
        toolOutputs: [Microsoft.Azure.OpenAI.SubmitToolOutputsRunRequestToolOutputs],
        stream: Bool? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.RunObject {
        try await self.contract.threads.runs.submitToolOutputs(
            threadId: self.threadId,
            runId: self.runId,
            MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.SubmitToolOutputs(toolOutputs: toolOutputs, stream: stream)
        )
    }
}
