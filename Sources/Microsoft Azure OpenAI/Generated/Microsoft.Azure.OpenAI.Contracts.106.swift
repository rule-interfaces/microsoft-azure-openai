public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path {
    public struct VectorStore: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let vectorStoreId: String
    }
}

extension Microsoft.Azure.OpenAI.Path {
    public func vectorStore(_ vectorStoreId: String) -> Microsoft.Azure.OpenAI.Path.VectorStore { .init(contract: contract, vectorStoreId: vectorStoreId) }
}

extension Microsoft.Azure.OpenAI.Path.VectorStore {
    public func get() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.VectorStoreObject { try await self.contract.vectorStores.get(vectorStoreId: self.vectorStoreId).body }

    public func update(
        name: String? = nil,
        expiresAfter: Microsoft.Azure.OpenAI.VectorStoreExpirationAfter? = nil,
        metadata: JSON? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.VectorStoreObject {
        try await self.contract.vectorStores.update(
            vectorStoreId: self.vectorStoreId,
            MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Update(name: name, expiresAfter: expiresAfter, metadata: metadata)
        ).body
    }

    public func delete() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.DeleteVectorStoreResponse {
        try await self.contract.vectorStores.delete(vectorStoreId: self.vectorStoreId).body
    }

    public func search(
        query: MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Search.Query,
        rewriteQuery: Bool? = nil,
        maxNumResults: Int64? = nil,
        filters: MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Search.Filters? = nil,
        rankingOptions: Microsoft.Azure.OpenAI.VectorStoreSearchRequestRankingOptions? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.VectorStoreSearchResultsPage {
        try await self.contract.vectorStores.search(
            vectorStoreId: self.vectorStoreId,
            MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Search(query: query, rewriteQuery: rewriteQuery, maxNumResults: maxNumResults, filters: filters, rankingOptions: rankingOptions)
        ).body
    }

    public func getReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.GetHeaders, Microsoft.Azure.OpenAI.VectorStoreObject>
    {
        try await self.contract.vectorStores.get(vectorStoreId: self.vectorStoreId)
    }

    public func updateReply(
        name: String? = nil,
        expiresAfter: Microsoft.Azure.OpenAI.VectorStoreExpirationAfter? = nil,
        metadata: JSON? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.UpdateHeaders, Microsoft.Azure.OpenAI.VectorStoreObject> {
        try await self.contract.vectorStores.update(
            vectorStoreId: self.vectorStoreId,
            MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Update(name: name, expiresAfter: expiresAfter, metadata: metadata)
        )
    }

    public func deleteReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.DeleteHeaders, Microsoft.Azure.OpenAI.DeleteVectorStoreResponse>
    {
        try await self.contract.vectorStores.delete(vectorStoreId: self.vectorStoreId)
    }

    public func searchReply(
        query: MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Search.Query,
        rewriteQuery: Bool? = nil,
        maxNumResults: Int64? = nil,
        filters: MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Search.Filters? = nil,
        rankingOptions: Microsoft.Azure.OpenAI.VectorStoreSearchRequestRankingOptions? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.SearchHeaders, Microsoft.Azure.OpenAI.VectorStoreSearchResultsPage> {
        try await self.contract.vectorStores.search(
            vectorStoreId: self.vectorStoreId,
            MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Search(query: query, rewriteQuery: rewriteQuery, maxNumResults: maxNumResults, filters: filters, rankingOptions: rankingOptions)
        )
    }
}
