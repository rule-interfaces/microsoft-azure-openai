public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path {
    public struct Files: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
    }
}

extension Microsoft.Azure.OpenAI.Path {
    public var files: Microsoft.Azure.OpenAI.Path.Files { .init(contract: contract) }
}

extension Microsoft.Azure.OpenAI.Path.Files {
    public func list(
        purpose: String? = nil,
        limit: Int64? = nil,
        order: MicrosoftAzureOpenAIContracts.API.Files.Request.ListQuery.Order? = nil,
        after: String? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ListFilesResponse {
        try await self.contract.files.list(MicrosoftAzureOpenAIContracts.API.Files.Request.ListQuery(purpose: purpose, limit: limit, order: order, after: after)).body
    }

    public func create(
        file: HTTP.Body.Multipart.File,
        purpose: MicrosoftAzureOpenAIContracts.API.Files.Request.Create.Values.Purpose,
        expiresAfter: MicrosoftAzureOpenAIContracts.API.Files.Request.Create.Values.ExpiresAfter? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> MicrosoftAzureOpenAIContracts.API.Files.Reply.Create {
        try await self.contract.files.create(MicrosoftAzureOpenAIContracts.API.Files.Request.Create(file: file, purpose: purpose, expiresAfter: expiresAfter)).body
    }

    public func listReply(
        purpose: String? = nil,
        limit: Int64? = nil,
        order: MicrosoftAzureOpenAIContracts.API.Files.Request.ListQuery.Order? = nil,
        after: String? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Files.Reply.ListHeaders, Microsoft.Azure.OpenAI.ListFilesResponse> {
        try await self.contract.files.list(MicrosoftAzureOpenAIContracts.API.Files.Request.ListQuery(purpose: purpose, limit: limit, order: order, after: after))
    }

    public func createReply(
        file: HTTP.Body.Multipart.File,
        purpose: MicrosoftAzureOpenAIContracts.API.Files.Request.Create.Values.Purpose,
        expiresAfter: MicrosoftAzureOpenAIContracts.API.Files.Request.Create.Values.ExpiresAfter? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Files.Reply.CreateHeaders, MicrosoftAzureOpenAIContracts.API.Files.Reply.Create> {
        try await self.contract.files.create(MicrosoftAzureOpenAIContracts.API.Files.Request.Create(file: file, purpose: purpose, expiresAfter: expiresAfter))
    }
}
