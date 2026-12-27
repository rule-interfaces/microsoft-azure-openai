public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path.VectorStore.File {
    public struct Content: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let vectorStoreId: String
        package let fileId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.VectorStore.File {
    public var content: Microsoft.Azure.OpenAI.Path.VectorStore.File.Content { .init(contract: contract, vectorStoreId: vectorStoreId, fileId: fileId) }
}

extension Microsoft.Azure.OpenAI.Path.VectorStore.File.Content {
    public func get() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.VectorStoreSearchResultsPage {
        try await self.contract.vectorStores.files.content.get(vectorStoreId: self.vectorStoreId, fileId: self.fileId).body
    }

    public func getReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Content.Reply.GetHeaders, Microsoft.Azure.OpenAI.VectorStoreSearchResultsPage>
    {
        try await self.contract.vectorStores.files.content.get(vectorStoreId: self.vectorStoreId, fileId: self.fileId)
    }
}
