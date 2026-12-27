public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path.Container {
    public struct File: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let containerId: String
        package let fileId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.Container {
    public func file(_ fileId: String) -> Microsoft.Azure.OpenAI.Path.Container.File { .init(contract: contract, containerId: containerId, fileId: fileId) }
}

extension Microsoft.Azure.OpenAI.Path.Container.File {
    public func get() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ContainerFileResource {
        try await self.contract.containers.files.get(containerId: self.containerId, fileId: self.fileId).body
    }

    public func delete() async throws(Microsoft.Azure.OpenAI.Failure) { _ = try await self.contract.containers.files.delete(containerId: self.containerId, fileId: self.fileId) }

    public func getReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.GetHeaders, Microsoft.Azure.OpenAI.ContainerFileResource>
    {
        try await self.contract.containers.files.get(containerId: self.containerId, fileId: self.fileId)
    }

    public func deleteReply() async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.DeleteHeaders, HTTP.Reply.Nothing> {
        try await self.contract.containers.files.delete(containerId: self.containerId, fileId: self.fileId)
    }
}
