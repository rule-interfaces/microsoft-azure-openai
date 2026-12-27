public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path {
    public struct Threads: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
    }
}

extension Microsoft.Azure.OpenAI.Path {
    public var threads: Microsoft.Azure.OpenAI.Path.Threads { .init(contract: contract) }
}

extension Microsoft.Azure.OpenAI.Path.Threads {
    public func create(
        messages: [Microsoft.Azure.OpenAI.CreateMessageRequest]? = nil,
        toolResources: Microsoft.Azure.OpenAI.CreateThreadRequestToolResources? = nil,
        metadata: JSON? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ThreadObject {
        try await self.contract.threads.create(MicrosoftAzureOpenAIContracts.API.Threads.Request.Create(messages: messages, toolResources: toolResources, metadata: metadata)).body
    }

    public func createReply(
        messages: [Microsoft.Azure.OpenAI.CreateMessageRequest]? = nil,
        toolResources: Microsoft.Azure.OpenAI.CreateThreadRequestToolResources? = nil,
        metadata: JSON? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Threads.Reply.CreateHeaders, Microsoft.Azure.OpenAI.ThreadObject> {
        try await self.contract.threads.create(MicrosoftAzureOpenAIContracts.API.Threads.Request.Create(messages: messages, toolResources: toolResources, metadata: metadata))
    }
}
