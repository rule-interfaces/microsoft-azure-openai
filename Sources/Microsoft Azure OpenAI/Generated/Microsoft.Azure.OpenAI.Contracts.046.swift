public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path {
    public struct Batches: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
    }
}

extension Microsoft.Azure.OpenAI.Path {
    public var batches: Microsoft.Azure.OpenAI.Path.Batches { .init(contract: contract) }
}

extension Microsoft.Azure.OpenAI.Path.Batches {
    public func list(after: String? = nil, limit: Int32? = nil) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ListBatchesResponse {
        try await self.contract.batches.list(MicrosoftAzureOpenAIContracts.API.Batches.Request.ListQuery(after: after, limit: limit)).body
    }

    public func create(
        endpoint: MicrosoftAzureOpenAIContracts.API.Batches.Request.Create.Endpoint,
        inputFileId: String? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> MicrosoftAzureOpenAIContracts.API.Batches.Reply.Create {
        try await self.contract.batches.create(MicrosoftAzureOpenAIContracts.API.Batches.Request.Create(endpoint: endpoint, inputFileId: inputFileId)).body
    }

    public func listReply(
        after: String? = nil,
        limit: Int32? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Batches.Reply.ListHeaders, Microsoft.Azure.OpenAI.ListBatchesResponse> {
        try await self.contract.batches.list(MicrosoftAzureOpenAIContracts.API.Batches.Request.ListQuery(after: after, limit: limit))
    }

    public func createReply(
        endpoint: MicrosoftAzureOpenAIContracts.API.Batches.Request.Create.Endpoint,
        inputFileId: String? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Batches.Reply.CreateHeaders, MicrosoftAzureOpenAIContracts.API.Batches.Reply.Create> {
        try await self.contract.batches.create(MicrosoftAzureOpenAIContracts.API.Batches.Request.Create(endpoint: endpoint, inputFileId: inputFileId))
    }
}
