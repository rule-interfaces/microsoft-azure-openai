public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path.VectorStore {
    public struct File: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let vectorStoreId: String
        package let fileId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.VectorStore {
    public func file(_ fileId: String) -> Microsoft.Azure.OpenAI.Path.VectorStore.File { .init(contract: contract, vectorStoreId: vectorStoreId, fileId: fileId) }
}

extension Microsoft.Azure.OpenAI.Path.VectorStore.File {
    public func get() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.VectorStoreFileObject {
        try await self.contract.vectorStores.files.get(vectorStoreId: self.vectorStoreId, fileId: self.fileId).body
    }

    public func update(attributes: JSON? = nil) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.VectorStoreFileObject {
        try await self.contract.vectorStores.files.update(
            vectorStoreId: self.vectorStoreId,
            fileId: self.fileId,
            MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.Update(attributes: attributes)
        ).body
    }

    public func delete() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.DeleteVectorStoreFileResponse {
        try await self.contract.vectorStores.files.delete(vectorStoreId: self.vectorStoreId, fileId: self.fileId).body
    }

    public func getReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.GetHeaders, Microsoft.Azure.OpenAI.VectorStoreFileObject>
    {
        try await self.contract.vectorStores.files.get(vectorStoreId: self.vectorStoreId, fileId: self.fileId)
    }

    public func updateReply(
        attributes: JSON? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.UpdateHeaders, Microsoft.Azure.OpenAI.VectorStoreFileObject> {
        try await self.contract.vectorStores.files.update(
            vectorStoreId: self.vectorStoreId,
            fileId: self.fileId,
            MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.Update(attributes: attributes)
        )
    }

    public func deleteReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.DeleteHeaders, Microsoft.Azure.OpenAI.DeleteVectorStoreFileResponse>
    {
        try await self.contract.vectorStores.files.delete(vectorStoreId: self.vectorStoreId, fileId: self.fileId)
    }
}
