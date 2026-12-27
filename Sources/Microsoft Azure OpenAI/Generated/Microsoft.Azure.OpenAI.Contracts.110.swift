public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path.VectorStore.Batch {
    public struct Files: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let vectorStoreId: String
        package let batchId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.VectorStore.Batch {
    public var files: Microsoft.Azure.OpenAI.Path.VectorStore.Batch.Files { .init(contract: contract, vectorStoreId: vectorStoreId, batchId: batchId) }
}

extension Microsoft.Azure.OpenAI.Path.VectorStore.Batch.Files {
    public func list(
        limit: Int32? = nil,
        order: MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Request.ListQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil,
        filter: MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Request.ListQuery.Filter? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ListVectorStoreFilesResponse {
        try await self.contract.vectorStores.fileBatches.files.list(
            vectorStoreId: self.vectorStoreId,
            batchId: self.batchId,
            MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Request.ListQuery(limit: limit, order: order, after: after, before: before, filter: filter)
        ).body
    }

    public func listReply(
        limit: Int32? = nil,
        order: MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Request.ListQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil,
        filter: MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Request.ListQuery.Filter? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Reply.ListHeaders, Microsoft.Azure.OpenAI.ListVectorStoreFilesResponse>
    {
        try await self.contract.vectorStores.fileBatches.files.list(
            vectorStoreId: self.vectorStoreId,
            batchId: self.batchId,
            MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Request.ListQuery(limit: limit, order: order, after: after, before: before, filter: filter)
        )
    }
}
