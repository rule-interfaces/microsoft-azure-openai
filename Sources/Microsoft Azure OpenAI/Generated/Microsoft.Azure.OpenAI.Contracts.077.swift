public import Async_Sequence
public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path {
    public struct Responses: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
    }
}

extension Microsoft.Azure.OpenAI.Path {
    public var responses: Microsoft.Azure.OpenAI.Path.Responses { .init(contract: contract) }
}

extension Microsoft.Azure.OpenAI.Path.Responses {
    public func create(
        metadata: JSON? = nil,
        topLogprobs: Int64? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        user: String? = nil,
        safetyIdentifier: String? = nil,
        promptCacheKey: String? = nil,
        promptCacheRetention: MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.PromptCacheRetention? = nil,
        previousResponseId: String? = nil,
        model: String? = nil,
        reasoning: Microsoft.Azure.OpenAI.Reasoning? = nil,
        background: Bool? = nil,
        maxToolCalls: Int64? = nil,
        text: Microsoft.Azure.OpenAI.ResponseTextParam? = nil,
        tools: [Microsoft.Azure.OpenAI.Tool]? = nil,
        toolChoice: MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.ToolChoice? = nil,
        prompt: Microsoft.Azure.OpenAI.Prompt? = nil,
        truncation: MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.Truncation? = nil,
        input: Microsoft.Azure.OpenAI.InputParam? = nil,
        include: [Microsoft.Azure.OpenAI.IncludeEnum]? = nil,
        parallelToolCalls: Bool? = nil,
        store: Bool? = nil,
        instructions: String? = nil,
        streamOptions: Microsoft.Azure.OpenAI.ResponseStreamOptions? = nil,
        conversation: Microsoft.Azure.OpenAI.ConversationParam? = nil,
        contextManagement: [Microsoft.Azure.OpenAI.ContextManagementParam]? = nil,
        maxOutputTokens: Int64? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create {
        try await self.contract.responses.create(
            MicrosoftAzureOpenAIContracts.API.Responses.Request.Create(
                metadata: metadata,
                topLogprobs: topLogprobs,
                temperature: temperature,
                topP: topP,
                user: user,
                safetyIdentifier: safetyIdentifier,
                promptCacheKey: promptCacheKey,
                promptCacheRetention: promptCacheRetention,
                previousResponseId: previousResponseId,
                model: model,
                reasoning: reasoning,
                background: background,
                maxToolCalls: maxToolCalls,
                text: text,
                tools: tools,
                toolChoice: toolChoice,
                prompt: prompt,
                truncation: truncation,
                input: input,
                include: include,
                parallelToolCalls: parallelToolCalls,
                store: store,
                instructions: instructions,
                streamOptions: streamOptions,
                conversation: conversation,
                contextManagement: contextManagement,
                maxOutputTokens: maxOutputTokens
            )
        ).body
    }

    public func createStream(
        metadata: JSON? = nil,
        topLogprobs: Int64? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        user: String? = nil,
        safetyIdentifier: String? = nil,
        promptCacheKey: String? = nil,
        promptCacheRetention: MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.PromptCacheRetention? = nil,
        previousResponseId: String? = nil,
        model: String? = nil,
        reasoning: Microsoft.Azure.OpenAI.Reasoning? = nil,
        background: Bool? = nil,
        maxToolCalls: Int64? = nil,
        text: Microsoft.Azure.OpenAI.ResponseTextParam? = nil,
        tools: [Microsoft.Azure.OpenAI.Tool]? = nil,
        toolChoice: MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.ToolChoice? = nil,
        prompt: Microsoft.Azure.OpenAI.Prompt? = nil,
        truncation: MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.Truncation? = nil,
        input: Microsoft.Azure.OpenAI.InputParam? = nil,
        include: [Microsoft.Azure.OpenAI.IncludeEnum]? = nil,
        parallelToolCalls: Bool? = nil,
        store: Bool? = nil,
        instructions: String? = nil,
        streamOptions: Microsoft.Azure.OpenAI.ResponseStreamOptions? = nil,
        conversation: Microsoft.Azure.OpenAI.ConversationParam? = nil,
        contextManagement: [Microsoft.Azure.OpenAI.ContextManagementParam]? = nil,
        maxOutputTokens: Int64? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Async.Sequence.Witness<Microsoft.Azure.OpenAI.ResponseStreamEvent, Microsoft.Azure.OpenAI.Failure> {
        try await self.contract.responses.createStream(
            MicrosoftAzureOpenAIContracts.API.Responses.Request.Create(
                metadata: metadata,
                topLogprobs: topLogprobs,
                temperature: temperature,
                topP: topP,
                user: user,
                safetyIdentifier: safetyIdentifier,
                promptCacheKey: promptCacheKey,
                promptCacheRetention: promptCacheRetention,
                previousResponseId: previousResponseId,
                model: model,
                reasoning: reasoning,
                background: background,
                maxToolCalls: maxToolCalls,
                text: text,
                tools: tools,
                toolChoice: toolChoice,
                prompt: prompt,
                truncation: truncation,
                input: input,
                include: include,
                parallelToolCalls: parallelToolCalls,
                store: store,
                instructions: instructions,
                streamOptions: streamOptions,
                conversation: conversation,
                contextManagement: contextManagement,
                maxOutputTokens: maxOutputTokens
            )
        )
    }

    public func createReply(
        metadata: JSON? = nil,
        topLogprobs: Int64? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        user: String? = nil,
        safetyIdentifier: String? = nil,
        promptCacheKey: String? = nil,
        promptCacheRetention: MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.PromptCacheRetention? = nil,
        previousResponseId: String? = nil,
        model: String? = nil,
        reasoning: Microsoft.Azure.OpenAI.Reasoning? = nil,
        background: Bool? = nil,
        maxToolCalls: Int64? = nil,
        text: Microsoft.Azure.OpenAI.ResponseTextParam? = nil,
        tools: [Microsoft.Azure.OpenAI.Tool]? = nil,
        toolChoice: MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.ToolChoice? = nil,
        prompt: Microsoft.Azure.OpenAI.Prompt? = nil,
        truncation: MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.Truncation? = nil,
        input: Microsoft.Azure.OpenAI.InputParam? = nil,
        include: [Microsoft.Azure.OpenAI.IncludeEnum]? = nil,
        parallelToolCalls: Bool? = nil,
        store: Bool? = nil,
        instructions: String? = nil,
        streamOptions: Microsoft.Azure.OpenAI.ResponseStreamOptions? = nil,
        conversation: Microsoft.Azure.OpenAI.ConversationParam? = nil,
        contextManagement: [Microsoft.Azure.OpenAI.ContextManagementParam]? = nil,
        maxOutputTokens: Int64? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Responses.Reply.CreateHeaders, MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create> {
        try await self.contract.responses.create(
            MicrosoftAzureOpenAIContracts.API.Responses.Request.Create(
                metadata: metadata,
                topLogprobs: topLogprobs,
                temperature: temperature,
                topP: topP,
                user: user,
                safetyIdentifier: safetyIdentifier,
                promptCacheKey: promptCacheKey,
                promptCacheRetention: promptCacheRetention,
                previousResponseId: previousResponseId,
                model: model,
                reasoning: reasoning,
                background: background,
                maxToolCalls: maxToolCalls,
                text: text,
                tools: tools,
                toolChoice: toolChoice,
                prompt: prompt,
                truncation: truncation,
                input: input,
                include: include,
                parallelToolCalls: parallelToolCalls,
                store: store,
                instructions: instructions,
                streamOptions: streamOptions,
                conversation: conversation,
                contextManagement: contextManagement,
                maxOutputTokens: maxOutputTokens
            )
        )
    }
}
