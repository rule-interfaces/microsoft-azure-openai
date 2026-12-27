public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path {
    public struct Containers: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
    }
}

extension Microsoft.Azure.OpenAI.Path {
    public var containers: Microsoft.Azure.OpenAI.Path.Containers { .init(contract: contract) }
}

extension Microsoft.Azure.OpenAI.Path.Containers {
    public func list(
        limit: Int32? = nil,
        order: MicrosoftAzureOpenAIContracts.API.Containers.Request.ListQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ContainerListResource {
        try await self.contract.containers.list(MicrosoftAzureOpenAIContracts.API.Containers.Request.ListQuery(limit: limit, order: order, after: after, before: before)).body
    }

    public func create(
        name: String,
        fileIds: [String]? = nil,
        expiresAfter: Microsoft.Azure.OpenAI.CreateContainerBodyExpiresAfter? = nil,
        skills: [Microsoft.Azure.OpenAI.ContainerSkill]? = nil,
        memoryLimit: MicrosoftAzureOpenAIContracts.API.Containers.Request.Create.MemoryLimit? = nil,
        networkPolicy: Microsoft.Azure.OpenAI.ContainerNetworkPolicyParam? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ContainerResource {
        try await self.contract.containers.create(
            MicrosoftAzureOpenAIContracts.API.Containers.Request.Create(
                name: name,
                fileIds: fileIds,
                expiresAfter: expiresAfter,
                skills: skills,
                memoryLimit: memoryLimit,
                networkPolicy: networkPolicy
            )
        ).body
    }

    public func listReply(
        limit: Int32? = nil,
        order: MicrosoftAzureOpenAIContracts.API.Containers.Request.ListQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Containers.Reply.ListHeaders, Microsoft.Azure.OpenAI.ContainerListResource> {
        try await self.contract.containers.list(MicrosoftAzureOpenAIContracts.API.Containers.Request.ListQuery(limit: limit, order: order, after: after, before: before))
    }

    public func createReply(
        name: String,
        fileIds: [String]? = nil,
        expiresAfter: Microsoft.Azure.OpenAI.CreateContainerBodyExpiresAfter? = nil,
        skills: [Microsoft.Azure.OpenAI.ContainerSkill]? = nil,
        memoryLimit: MicrosoftAzureOpenAIContracts.API.Containers.Request.Create.MemoryLimit? = nil,
        networkPolicy: Microsoft.Azure.OpenAI.ContainerNetworkPolicyParam? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Containers.Reply.CreateHeaders, Microsoft.Azure.OpenAI.ContainerResource> {
        try await self.contract.containers.create(
            MicrosoftAzureOpenAIContracts.API.Containers.Request.Create(
                name: name,
                fileIds: fileIds,
                expiresAfter: expiresAfter,
                skills: skills,
                memoryLimit: memoryLimit,
                networkPolicy: networkPolicy
            )
        )
    }
}
