public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path.VectorStore {
    public struct FileBatches: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let vectorStoreId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.VectorStore {
    public var fileBatches: Microsoft.Azure.OpenAI.Path.VectorStore.FileBatches { .init(contract: contract, vectorStoreId: vectorStoreId) }
}

extension Microsoft.Azure.OpenAI.Path.VectorStore.FileBatches {
    public func create(
        fileIds: [String]? = nil,
        files: [Microsoft.Azure.OpenAI.CreateVectorStoreFileRequest]? = nil,
        chunkingStrategy: Microsoft.Azure.OpenAI.ChunkingStrategyRequestParam? = nil,
        attributes: JSON? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.VectorStoreFileBatchObject {
        try await self.contract.vectorStores.fileBatches.create(
            vectorStoreId: self.vectorStoreId,
            MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Request.Create(fileIds: fileIds, files: files, chunkingStrategy: chunkingStrategy, attributes: attributes)
        ).body
    }

    public func createReply(
        fileIds: [String]? = nil,
        files: [Microsoft.Azure.OpenAI.CreateVectorStoreFileRequest]? = nil,
        chunkingStrategy: Microsoft.Azure.OpenAI.ChunkingStrategyRequestParam? = nil,
        attributes: JSON? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply.CreateHeaders, Microsoft.Azure.OpenAI.VectorStoreFileBatchObject>
    {
        try await self.contract.vectorStores.fileBatches.create(
            vectorStoreId: self.vectorStoreId,
            MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Request.Create(fileIds: fileIds, files: files, chunkingStrategy: chunkingStrategy, attributes: attributes)
        )
    }
}
