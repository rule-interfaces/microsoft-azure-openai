public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path.VectorStore {
    public struct Batch: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let vectorStoreId: String
        package let batchId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.VectorStore {
    public func batch(_ batchId: String) -> Microsoft.Azure.OpenAI.Path.VectorStore.Batch { .init(contract: contract, vectorStoreId: vectorStoreId, batchId: batchId) }
}

extension Microsoft.Azure.OpenAI.Path.VectorStore.Batch {
    public func get() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.VectorStoreFileBatchObject {
        try await self.contract.vectorStores.fileBatches.get(vectorStoreId: self.vectorStoreId, batchId: self.batchId).body
    }

    public func cancel() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.VectorStoreFileBatchObject {
        try await self.contract.vectorStores.fileBatches.cancel(vectorStoreId: self.vectorStoreId, batchId: self.batchId).body
    }

    public func getReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply.GetHeaders, Microsoft.Azure.OpenAI.VectorStoreFileBatchObject>
    {
        try await self.contract.vectorStores.fileBatches.get(vectorStoreId: self.vectorStoreId, batchId: self.batchId)
    }

    public func cancelReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply.CancelHeaders, Microsoft.Azure.OpenAI.VectorStoreFileBatchObject>
    {
        try await self.contract.vectorStores.fileBatches.cancel(vectorStoreId: self.vectorStoreId, batchId: self.batchId)
    }
}
