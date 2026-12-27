public import JSON
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path.Threads {
    public struct Runs: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
    }
}

extension Microsoft.Azure.OpenAI.Path.Threads {
    public var runs: Microsoft.Azure.OpenAI.Path.Threads.Runs { .init(contract: contract) }
}

extension Microsoft.Azure.OpenAI.Path.Threads.Runs {
    public func create(
        assistantId: String,
        thread: Microsoft.Azure.OpenAI.CreateThreadRequest? = nil,
        model: String? = nil,
        instructions: String? = nil,
        tools: [Microsoft.Azure.OpenAI.AssistantTool]? = nil,
        toolResources: Microsoft.Azure.OpenAI.CreateThreadAndRunRequestToolResources? = nil,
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
            MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.CreateRequest(
                assistantId: assistantId,
                thread: thread,
                model: model,
                instructions: instructions,
                tools: tools,
                toolResources: toolResources,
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
