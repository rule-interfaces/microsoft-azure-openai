public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path.VectorStore {
    public struct Files: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let vectorStoreId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.VectorStore {
    public var files: Microsoft.Azure.OpenAI.Path.VectorStore.Files { .init(contract: contract, vectorStoreId: vectorStoreId) }
}

extension Microsoft.Azure.OpenAI.Path.VectorStore.Files {
    public func list(
        limit: Int32? = nil,
        order: MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.ListQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil,
        filter: MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.ListQuery.Filter? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ListVectorStoreFilesResponse {
        try await self.contract.vectorStores.files.list(
            vectorStoreId: self.vectorStoreId,
            MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.ListQuery(limit: limit, order: order, after: after, before: before, filter: filter)
        ).body
    }

    public func create(
        fileId: String,
        chunkingStrategy: Microsoft.Azure.OpenAI.ChunkingStrategyRequestParam? = nil,
        attributes: JSON? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.VectorStoreFileObject {
        try await self.contract.vectorStores.files.create(
            vectorStoreId: self.vectorStoreId,
            MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.Create(fileId: fileId, chunkingStrategy: chunkingStrategy, attributes: attributes)
        ).body
    }

    public func listReply(
        limit: Int32? = nil,
        order: MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.ListQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil,
        filter: MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.ListQuery.Filter? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.ListHeaders, Microsoft.Azure.OpenAI.ListVectorStoreFilesResponse> {
        try await self.contract.vectorStores.files.list(
            vectorStoreId: self.vectorStoreId,
            MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.ListQuery(limit: limit, order: order, after: after, before: before, filter: filter)
        )
    }

    public func createReply(
        fileId: String,
        chunkingStrategy: Microsoft.Azure.OpenAI.ChunkingStrategyRequestParam? = nil,
        attributes: JSON? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.CreateHeaders, Microsoft.Azure.OpenAI.VectorStoreFileObject> {
        try await self.contract.vectorStores.files.create(
            vectorStoreId: self.vectorStoreId,
            MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.Create(fileId: fileId, chunkingStrategy: chunkingStrategy, attributes: attributes)
        )
    }
}
