public import JSON
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path.Thread {
    public struct Runs: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let threadId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.Thread {
    public var runs: Microsoft.Azure.OpenAI.Path.Thread.Runs { .init(contract: contract, threadId: threadId) }
}

extension Microsoft.Azure.OpenAI.Path.Thread.Runs {
    public func list(
        limit: Int64? = nil,
        order: MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.ListQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ListRunsResponse {
        try await self.contract.threads.runs.list(threadId: self.threadId, MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.ListQuery(limit: limit, order: order, after: after, before: before))
    }

    public func create(
        assistantId: String,
        model: String? = nil,
        reasoningEffort: MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.CreateThreadId.ReasoningEffort? = nil,
        instructions: String? = nil,
        additionalInstructions: String? = nil,
        additionalMessages: [Microsoft.Azure.OpenAI.CreateMessageRequest]? = nil,
        tools: [Microsoft.Azure.OpenAI.AssistantTool]? = nil,
        metadata: JSON? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        stream: Bool? = nil,
        maxPromptTokens: Int64? = nil,
        maxCompletionTokens: Int64? = nil,
        truncationStrategy: Microsoft.Azure.OpenAI.TruncationObject? = nil,
        toolChoice: Microsoft.Azure.OpenAI.AssistantsApiToolChoiceOption? = nil,
        parallelToolCalls: Bool? = nil,
        responseFormat: Microsoft.Azure.OpenAI.AssistantsApiResponseFormatOption? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.RunObject {
        try await self.contract.threads.runs.create(
            threadId: self.threadId,
            MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.CreateThreadId(
                assistantId: assistantId,
                model: model,
                reasoningEffort: reasoningEffort,
                instructions: instructions,
                additionalInstructions: additionalInstructions,
                additionalMessages: additionalMessages,
                tools: tools,
                metadata: metadata,
                temperature: temperature,
                topP: topP,
                stream: stream,
                maxPromptTokens: maxPromptTokens,
                maxCompletionTokens: maxCompletionTokens,
                truncationStrategy: truncationStrategy,
                toolChoice: toolChoice,
                parallelToolCalls: parallelToolCalls,
                responseFormat: responseFormat
            )
        )
    }
}
