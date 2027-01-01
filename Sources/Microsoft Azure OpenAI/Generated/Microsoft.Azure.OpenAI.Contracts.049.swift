public import Async_Sequence
public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path {
    public struct Completions: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
    }
}

extension Microsoft.Azure.OpenAI.Path {
    public var completions: Microsoft.Azure.OpenAI.Path.Completions { .init(contract: contract) }
}

extension Microsoft.Azure.OpenAI.Path.Completions {
    public func create(
        model: String,
        bestOf: Int64? = nil,
        echo: Bool? = nil,
        frequencyPenalty: Double? = nil,
        logitBias: JSON? = nil,
        logprobs: Int64? = nil,
        maxTokens: Int64? = nil,
        n: Int64? = nil,
        presencePenalty: Double? = nil,
        seed: Int64? = nil,
        stop: Microsoft.Azure.OpenAI.StopConfiguration? = nil,
        streamOptions: Microsoft.Azure.OpenAI.ChatCompletionStreamOptions? = nil,
        suffix: String? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        user: String? = nil,
        prompt: MicrosoftAzureOpenAIContracts.API.Completions.Request.Create.Prompt? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.CreateCompletionResponse {
        try await self.contract.completions.create(
            MicrosoftAzureOpenAIContracts.API.Completions.Request.Create(
                model: model,
                bestOf: bestOf,
                echo: echo,
                frequencyPenalty: frequencyPenalty,
                logitBias: logitBias,
                logprobs: logprobs,
                maxTokens: maxTokens,
                n: n,
                presencePenalty: presencePenalty,
                seed: seed,
                stop: stop,
                streamOptions: streamOptions,
                suffix: suffix,
                temperature: temperature,
                topP: topP,
                user: user,
                prompt: prompt
            )
        ).body
    }

    public func createStream(
        model: String,
        bestOf: Int64? = nil,
        echo: Bool? = nil,
        frequencyPenalty: Double? = nil,
        logitBias: JSON? = nil,
        logprobs: Int64? = nil,
        maxTokens: Int64? = nil,
        n: Int64? = nil,
        presencePenalty: Double? = nil,
        seed: Int64? = nil,
        stop: Microsoft.Azure.OpenAI.StopConfiguration? = nil,
        streamOptions: Microsoft.Azure.OpenAI.ChatCompletionStreamOptions? = nil,
        suffix: String? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        user: String? = nil,
        prompt: MicrosoftAzureOpenAIContracts.API.Completions.Request.Create.Prompt? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Async.Sequence.Witness<Microsoft.Azure.OpenAI.CreateCompletionResponse, Microsoft.Azure.OpenAI.Failure> {
        try await self.contract.completions.createStream(
            MicrosoftAzureOpenAIContracts.API.Completions.Request.Create(
                model: model,
                bestOf: bestOf,
                echo: echo,
                frequencyPenalty: frequencyPenalty,
                logitBias: logitBias,
                logprobs: logprobs,
                maxTokens: maxTokens,
                n: n,
                presencePenalty: presencePenalty,
                seed: seed,
                stop: stop,
                streamOptions: streamOptions,
                suffix: suffix,
                temperature: temperature,
                topP: topP,
                user: user,
                prompt: prompt
            )
        )
    }

    public func createReply(
        model: String,
        bestOf: Int64? = nil,
        echo: Bool? = nil,
        frequencyPenalty: Double? = nil,
        logitBias: JSON? = nil,
        logprobs: Int64? = nil,
        maxTokens: Int64? = nil,
        n: Int64? = nil,
        presencePenalty: Double? = nil,
        seed: Int64? = nil,
        stop: Microsoft.Azure.OpenAI.StopConfiguration? = nil,
        streamOptions: Microsoft.Azure.OpenAI.ChatCompletionStreamOptions? = nil,
        suffix: String? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        user: String? = nil,
        prompt: MicrosoftAzureOpenAIContracts.API.Completions.Request.Create.Prompt? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Completions.Reply.CreateHeaders, Microsoft.Azure.OpenAI.CreateCompletionResponse> {
        try await self.contract.completions.create(
            MicrosoftAzureOpenAIContracts.API.Completions.Request.Create(
                model: model,
                bestOf: bestOf,
                echo: echo,
                frequencyPenalty: frequencyPenalty,
                logitBias: logitBias,
                logprobs: logprobs,
                maxTokens: maxTokens,
                n: n,
                presencePenalty: presencePenalty,
                seed: seed,
                stop: stop,
                streamOptions: streamOptions,
                suffix: suffix,
                temperature: temperature,
                topP: topP,
                user: user,
                prompt: prompt
            )
        )
    }
}
