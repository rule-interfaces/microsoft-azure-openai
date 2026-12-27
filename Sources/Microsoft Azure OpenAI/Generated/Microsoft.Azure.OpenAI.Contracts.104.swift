public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path.Thread.Run {
    public struct Step: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let threadId: String
        package let runId: String
        package let stepId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.Thread.Run {
    public func step(_ stepId: String) -> Microsoft.Azure.OpenAI.Path.Thread.Run.Step { .init(contract: contract, threadId: threadId, runId: runId, stepId: stepId) }
}

extension Microsoft.Azure.OpenAI.Path.Thread.Run.Step {
    public func get() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.RunStepObject {
        try await self.contract.threads.runs.steps.get(threadId: self.threadId, runId: self.runId, stepId: self.stepId)
    }
}
