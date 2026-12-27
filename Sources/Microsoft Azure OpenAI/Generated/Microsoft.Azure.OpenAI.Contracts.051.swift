public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path {
    public struct Conversations: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
    }
}

extension Microsoft.Azure.OpenAI.Path {
    public var conversations: Microsoft.Azure.OpenAI.Path.Conversations { .init(contract: contract) }
}

extension Microsoft.Azure.OpenAI.Path.Conversations {
    public func create(metadata: JSON? = nil, items: [Microsoft.Azure.OpenAI.InputItem]? = nil) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ConversationResource {
        try await self.contract.conversations.create(MicrosoftAzureOpenAIContracts.API.Conversations.Request.Create(metadata: metadata, items: items)).body
    }

    public func createReply(
        metadata: JSON? = nil,
        items: [Microsoft.Azure.OpenAI.InputItem]? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Conversations.Reply.CreateHeaders, Microsoft.Azure.OpenAI.ConversationResource> {
        try await self.contract.conversations.create(MicrosoftAzureOpenAIContracts.API.Conversations.Request.Create(metadata: metadata, items: items))
    }
}
