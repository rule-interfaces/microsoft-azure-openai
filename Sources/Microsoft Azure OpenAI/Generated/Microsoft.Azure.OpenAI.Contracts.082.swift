public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path {
    public struct Container: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let containerId: String
    }
}

extension Microsoft.Azure.OpenAI.Path {
    public func container(_ containerId: String) -> Microsoft.Azure.OpenAI.Path.Container { .init(contract: contract, containerId: containerId) }
}

extension Microsoft.Azure.OpenAI.Path.Container {
    public func get() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ContainerResource { try await self.contract.containers.get(containerId: self.containerId).body }

    public func delete() async throws(Microsoft.Azure.OpenAI.Failure) { _ = try await self.contract.containers.delete(containerId: self.containerId) }

    public func getReply() async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Containers.Reply.GetHeaders, Microsoft.Azure.OpenAI.ContainerResource> {
        try await self.contract.containers.get(containerId: self.containerId)
    }

    public func deleteReply() async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Containers.Reply.DeleteHeaders, HTTP.Reply.Nothing> {
        try await self.contract.containers.delete(containerId: self.containerId)
    }
}
