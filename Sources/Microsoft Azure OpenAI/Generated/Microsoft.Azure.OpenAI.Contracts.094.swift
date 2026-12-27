public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path {
    public struct File: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let fileId: String
    }
}

extension Microsoft.Azure.OpenAI.Path {
    public func file(_ fileId: String) -> Microsoft.Azure.OpenAI.Path.File { .init(contract: contract, fileId: fileId) }
}

extension Microsoft.Azure.OpenAI.Path.File {
    public func get() async throws(Microsoft.Azure.OpenAI.Failure) -> MicrosoftAzureOpenAIContracts.API.Files.Reply.Get { try await self.contract.files.get(fileId: self.fileId).body }

    public func delete() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.DeleteFileResponse { try await self.contract.files.delete(fileId: self.fileId).body }

    public func getReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Files.Reply.GetHeaders, MicrosoftAzureOpenAIContracts.API.Files.Reply.Get>
    {
        try await self.contract.files.get(fileId: self.fileId)
    }

    public func deleteReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Files.Reply.DeleteHeaders, Microsoft.Azure.OpenAI.DeleteFileResponse>
    {
        try await self.contract.files.delete(fileId: self.fileId)
    }
}
