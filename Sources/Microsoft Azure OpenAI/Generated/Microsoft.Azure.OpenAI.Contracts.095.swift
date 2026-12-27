public import Byte
public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path.File {
    public struct Content: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let fileId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.File {
    public var content: Microsoft.Azure.OpenAI.Path.File.Content { .init(contract: contract, fileId: fileId) }
}

extension Microsoft.Azure.OpenAI.Path.File.Content {
    public func get() async throws(Microsoft.Azure.OpenAI.Failure) -> [Byte] { try await self.contract.files.content.get(fileId: self.fileId).body }

    public func getReply() async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Files.Content.Reply.GetHeaders, [Byte]> {
        try await self.contract.files.content.get(fileId: self.fileId)
    }
}
