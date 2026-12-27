public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path {
    public struct VectorStores: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
    }
}

extension Microsoft.Azure.OpenAI.Path {
    public var vectorStores: Microsoft.Azure.OpenAI.Path.VectorStores { .init(contract: contract) }
}

extension Microsoft.Azure.OpenAI.Path.VectorStores {
    public func list(
        limit: Int32? = nil,
        order: MicrosoftAzureOpenAIContracts.API.VectorStores.Request.ListQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ListVectorStoresResponse {
        try await self.contract.vectorStores.list(MicrosoftAzureOpenAIContracts.API.VectorStores.Request.ListQuery(limit: limit, order: order, after: after, before: before)).body
    }

    public func create(
        fileIds: [String]? = nil,
        name: String? = nil,
        description: String? = nil,
        expiresAfter: Microsoft.Azure.OpenAI.VectorStoreExpirationAfter? = nil,
        chunkingStrategy: Microsoft.Azure.OpenAI.ChunkingStrategyRequestParam? = nil,
        metadata: JSON? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.VectorStoreObject {
        try await self.contract.vectorStores.create(
            MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Create(
                fileIds: fileIds,
                name: name,
                description: description,
                expiresAfter: expiresAfter,
                chunkingStrategy: chunkingStrategy,
                metadata: metadata
            )
        ).body
    }

    public func listReply(
        limit: Int32? = nil,
        order: MicrosoftAzureOpenAIContracts.API.VectorStores.Request.ListQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.ListHeaders, Microsoft.Azure.OpenAI.ListVectorStoresResponse> {
        try await self.contract.vectorStores.list(MicrosoftAzureOpenAIContracts.API.VectorStores.Request.ListQuery(limit: limit, order: order, after: after, before: before))
    }

    public func createReply(
        fileIds: [String]? = nil,
        name: String? = nil,
        description: String? = nil,
        expiresAfter: Microsoft.Azure.OpenAI.VectorStoreExpirationAfter? = nil,
        chunkingStrategy: Microsoft.Azure.OpenAI.ChunkingStrategyRequestParam? = nil,
        metadata: JSON? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.CreateHeaders, Microsoft.Azure.OpenAI.VectorStoreObject> {
        try await self.contract.vectorStores.create(
            MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Create(
                fileIds: fileIds,
                name: name,
                description: description,
                expiresAfter: expiresAfter,
                chunkingStrategy: chunkingStrategy,
                metadata: metadata
            )
        )
    }
}
