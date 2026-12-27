public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path {
    public struct Embeddings: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
    }
}

extension Microsoft.Azure.OpenAI.Path {
    public var embeddings: Microsoft.Azure.OpenAI.Path.Embeddings { .init(contract: contract) }
}

extension Microsoft.Azure.OpenAI.Path.Embeddings {
    public func create(
        input: MicrosoftAzureOpenAIContracts.API.Embeddings.Request.Create.Input,
        model: String,
        encodingFormat: MicrosoftAzureOpenAIContracts.API.Embeddings.Request.Create.EncodingFormat? = nil,
        dimensions: Int64? = nil,
        user: String? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.CreateEmbeddingResponse {
        try await self.contract.embeddings.create(
            MicrosoftAzureOpenAIContracts.API.Embeddings.Request.Create(input: input, model: model, encodingFormat: encodingFormat, dimensions: dimensions, user: user)
        ).body
    }

    public func createReply(
        input: MicrosoftAzureOpenAIContracts.API.Embeddings.Request.Create.Input,
        model: String,
        encodingFormat: MicrosoftAzureOpenAIContracts.API.Embeddings.Request.Create.EncodingFormat? = nil,
        dimensions: Int64? = nil,
        user: String? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Embeddings.Reply.CreateHeaders, Microsoft.Azure.OpenAI.CreateEmbeddingResponse> {
        try await self.contract.embeddings.create(
            MicrosoftAzureOpenAIContracts.API.Embeddings.Request.Create(input: input, model: model, encodingFormat: encodingFormat, dimensions: dimensions, user: user)
        )
    }
}
