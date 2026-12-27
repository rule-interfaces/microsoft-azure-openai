public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path.Container {
    public struct Files: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let containerId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.Container {
    public var files: Microsoft.Azure.OpenAI.Path.Container.Files { .init(contract: contract, containerId: containerId) }
}

extension Microsoft.Azure.OpenAI.Path.Container.Files {
    public func list(
        limit: Int32? = nil,
        order: MicrosoftAzureOpenAIContracts.API.Containers.Files.Request.ListQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ContainerFileListResource {
        try await self.contract.containers.files.list(
            containerId: self.containerId,
            MicrosoftAzureOpenAIContracts.API.Containers.Files.Request.ListQuery(limit: limit, order: order, after: after, before: before)
        ).body
    }

    public func create(file: HTTP.Body.Multipart.File? = nil, fileId: String? = nil) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ContainerFileResource {
        try await self.contract.containers.files.create(containerId: self.containerId, MicrosoftAzureOpenAIContracts.API.Containers.Files.Request.Create(file: file, fileId: fileId)).body
    }

    public func listReply(
        limit: Int32? = nil,
        order: MicrosoftAzureOpenAIContracts.API.Containers.Files.Request.ListQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.ListHeaders, Microsoft.Azure.OpenAI.ContainerFileListResource> {
        try await self.contract.containers.files.list(
            containerId: self.containerId,
            MicrosoftAzureOpenAIContracts.API.Containers.Files.Request.ListQuery(limit: limit, order: order, after: after, before: before)
        )
    }

    public func createReply(
        file: HTTP.Body.Multipart.File? = nil,
        fileId: String? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.CreateHeaders, Microsoft.Azure.OpenAI.ContainerFileResource> {
        try await self.contract.containers.files.create(containerId: self.containerId, MicrosoftAzureOpenAIContracts.API.Containers.Files.Request.Create(file: file, fileId: fileId))
    }
}
