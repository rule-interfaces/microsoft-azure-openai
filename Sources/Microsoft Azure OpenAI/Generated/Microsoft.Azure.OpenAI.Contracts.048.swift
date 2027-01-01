public import Async_Sequence
public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path.Chat {
    public struct Completions: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
    }
}

extension Microsoft.Azure.OpenAI.Path.Chat {
    public var completions: Microsoft.Azure.OpenAI.Path.Chat.Completions { .init(contract: contract) }
}

extension Microsoft.Azure.OpenAI.Path.Chat.Completions {
    public func create(
        messages: [Microsoft.Azure.OpenAI.ChatCompletionRequestMessage],
        model: String,
        metadata: JSON? = nil,
        topLogprobs: Int64? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        user: String? = nil,
        safetyIdentifier: String? = nil,
        promptCacheKey: String? = nil,
        promptCacheRetention: MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.PromptCacheRetention? = nil,
        modalities: [MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.Modalities]? = nil,
        verbosity: MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.Verbosity? = nil,
        reasoningEffort: MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.ReasoningEffort? = nil,
        maxCompletionTokens: Int64? = nil,
        frequencyPenalty: Double? = nil,
        presencePenalty: Double? = nil,
        responseFormat: Microsoft.Azure.OpenAI.CreateChatCompletionRequestResponseFormat? = nil,
        audio: Microsoft.Azure.OpenAI.CreateChatCompletionRequestAudio? = nil,
        store: Bool? = nil,
        stop: Microsoft.Azure.OpenAI.StopConfiguration? = nil,
        logitBias: JSON? = nil,
        logprobs: Bool? = nil,
        maxTokens: Int64? = nil,
        n: Int64? = nil,
        prediction: Microsoft.Azure.OpenAI.PredictionContent? = nil,
        seed: Int64? = nil,
        streamOptions: Microsoft.Azure.OpenAI.ChatCompletionStreamOptions? = nil,
        tools: [MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.Tools]? = nil,
        toolChoice: Microsoft.Azure.OpenAI.ChatCompletionToolChoiceOption? = nil,
        parallelToolCalls: Bool? = nil,
        functionCall: MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.FunctionCall? = nil,
        functions: [Microsoft.Azure.OpenAI.ChatCompletionFunctions]? = nil,
        userSecurityContext: Microsoft.Azure.OpenAI.UserSecurityContext? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.CreateChatCompletionResponse {
        try await self.contract.chat.completions.create(
            MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create(
                messages: messages,
                model: model,
                metadata: metadata,
                topLogprobs: topLogprobs,
                temperature: temperature,
                topP: topP,
                user: user,
                safetyIdentifier: safetyIdentifier,
                promptCacheKey: promptCacheKey,
                promptCacheRetention: promptCacheRetention,
                modalities: modalities,
                verbosity: verbosity,
                reasoningEffort: reasoningEffort,
                maxCompletionTokens: maxCompletionTokens,
                frequencyPenalty: frequencyPenalty,
                presencePenalty: presencePenalty,
                responseFormat: responseFormat,
                audio: audio,
                store: store,
                stop: stop,
                logitBias: logitBias,
                logprobs: logprobs,
                maxTokens: maxTokens,
                n: n,
                prediction: prediction,
                seed: seed,
                streamOptions: streamOptions,
                tools: tools,
                toolChoice: toolChoice,
                parallelToolCalls: parallelToolCalls,
                functionCall: functionCall,
                functions: functions,
                userSecurityContext: userSecurityContext
            )
        ).body
    }

    public func createStream(
        messages: [Microsoft.Azure.OpenAI.ChatCompletionRequestMessage],
        model: String,
        metadata: JSON? = nil,
        topLogprobs: Int64? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        user: String? = nil,
        safetyIdentifier: String? = nil,
        promptCacheKey: String? = nil,
        promptCacheRetention: MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.PromptCacheRetention? = nil,
        modalities: [MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.Modalities]? = nil,
        verbosity: MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.Verbosity? = nil,
        reasoningEffort: MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.ReasoningEffort? = nil,
        maxCompletionTokens: Int64? = nil,
        frequencyPenalty: Double? = nil,
        presencePenalty: Double? = nil,
        responseFormat: Microsoft.Azure.OpenAI.CreateChatCompletionRequestResponseFormat? = nil,
        audio: Microsoft.Azure.OpenAI.CreateChatCompletionRequestAudio? = nil,
        store: Bool? = nil,
        stop: Microsoft.Azure.OpenAI.StopConfiguration? = nil,
        logitBias: JSON? = nil,
        logprobs: Bool? = nil,
        maxTokens: Int64? = nil,
        n: Int64? = nil,
        prediction: Microsoft.Azure.OpenAI.PredictionContent? = nil,
        seed: Int64? = nil,
        streamOptions: Microsoft.Azure.OpenAI.ChatCompletionStreamOptions? = nil,
        tools: [MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.Tools]? = nil,
        toolChoice: Microsoft.Azure.OpenAI.ChatCompletionToolChoiceOption? = nil,
        parallelToolCalls: Bool? = nil,
        functionCall: MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.FunctionCall? = nil,
        functions: [Microsoft.Azure.OpenAI.ChatCompletionFunctions]? = nil,
        userSecurityContext: Microsoft.Azure.OpenAI.UserSecurityContext? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Async.Sequence.Witness<Microsoft.Azure.OpenAI.CreateChatCompletionStreamResponse, Microsoft.Azure.OpenAI.Failure> {
        try await self.contract.chat.completions.createStream(
            MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create(
                messages: messages,
                model: model,
                metadata: metadata,
                topLogprobs: topLogprobs,
                temperature: temperature,
                topP: topP,
                user: user,
                safetyIdentifier: safetyIdentifier,
                promptCacheKey: promptCacheKey,
                promptCacheRetention: promptCacheRetention,
                modalities: modalities,
                verbosity: verbosity,
                reasoningEffort: reasoningEffort,
                maxCompletionTokens: maxCompletionTokens,
                frequencyPenalty: frequencyPenalty,
                presencePenalty: presencePenalty,
                responseFormat: responseFormat,
                audio: audio,
                store: store,
                stop: stop,
                logitBias: logitBias,
                logprobs: logprobs,
                maxTokens: maxTokens,
                n: n,
                prediction: prediction,
                seed: seed,
                streamOptions: streamOptions,
                tools: tools,
                toolChoice: toolChoice,
                parallelToolCalls: parallelToolCalls,
                functionCall: functionCall,
                functions: functions,
                userSecurityContext: userSecurityContext
            )
        )
    }

    public func createReply(
        messages: [Microsoft.Azure.OpenAI.ChatCompletionRequestMessage],
        model: String,
        metadata: JSON? = nil,
        topLogprobs: Int64? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        user: String? = nil,
        safetyIdentifier: String? = nil,
        promptCacheKey: String? = nil,
        promptCacheRetention: MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.PromptCacheRetention? = nil,
        modalities: [MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.Modalities]? = nil,
        verbosity: MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.Verbosity? = nil,
        reasoningEffort: MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.ReasoningEffort? = nil,
        maxCompletionTokens: Int64? = nil,
        frequencyPenalty: Double? = nil,
        presencePenalty: Double? = nil,
        responseFormat: Microsoft.Azure.OpenAI.CreateChatCompletionRequestResponseFormat? = nil,
        audio: Microsoft.Azure.OpenAI.CreateChatCompletionRequestAudio? = nil,
        store: Bool? = nil,
        stop: Microsoft.Azure.OpenAI.StopConfiguration? = nil,
        logitBias: JSON? = nil,
        logprobs: Bool? = nil,
        maxTokens: Int64? = nil,
        n: Int64? = nil,
        prediction: Microsoft.Azure.OpenAI.PredictionContent? = nil,
        seed: Int64? = nil,
        streamOptions: Microsoft.Azure.OpenAI.ChatCompletionStreamOptions? = nil,
        tools: [MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.Tools]? = nil,
        toolChoice: Microsoft.Azure.OpenAI.ChatCompletionToolChoiceOption? = nil,
        parallelToolCalls: Bool? = nil,
        functionCall: MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.FunctionCall? = nil,
        functions: [Microsoft.Azure.OpenAI.ChatCompletionFunctions]? = nil,
        userSecurityContext: Microsoft.Azure.OpenAI.UserSecurityContext? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Chat.Completions.Reply.CreateHeaders, Microsoft.Azure.OpenAI.CreateChatCompletionResponse> {
        try await self.contract.chat.completions.create(
            MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create(
                messages: messages,
                model: model,
                metadata: metadata,
                topLogprobs: topLogprobs,
                temperature: temperature,
                topP: topP,
                user: user,
                safetyIdentifier: safetyIdentifier,
                promptCacheKey: promptCacheKey,
                promptCacheRetention: promptCacheRetention,
                modalities: modalities,
                verbosity: verbosity,
                reasoningEffort: reasoningEffort,
                maxCompletionTokens: maxCompletionTokens,
                frequencyPenalty: frequencyPenalty,
                presencePenalty: presencePenalty,
                responseFormat: responseFormat,
                audio: audio,
                store: store,
                stop: stop,
                logitBias: logitBias,
                logprobs: logprobs,
                maxTokens: maxTokens,
                n: n,
                prediction: prediction,
                seed: seed,
                streamOptions: streamOptions,
                tools: tools,
                toolChoice: toolChoice,
                parallelToolCalls: parallelToolCalls,
                functionCall: functionCall,
                functions: functions,
                userSecurityContext: userSecurityContext
            )
        )
    }
}
