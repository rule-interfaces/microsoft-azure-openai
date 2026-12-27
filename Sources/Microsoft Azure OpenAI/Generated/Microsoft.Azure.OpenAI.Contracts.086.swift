public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path {
    public struct Conversation: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let conversationId: String
    }
}

extension Microsoft.Azure.OpenAI.Path {
    public func conversation(_ conversationId: String) -> Microsoft.Azure.OpenAI.Path.Conversation { .init(contract: contract, conversationId: conversationId) }
}

extension Microsoft.Azure.OpenAI.Path.Conversation {
    public func get() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ConversationResource {
        try await self.contract.conversations.get(conversationId: self.conversationId).body
    }

    public func update(metadata: JSON? = nil) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ConversationResource {
        try await self.contract.conversations.update(conversationId: self.conversationId, MicrosoftAzureOpenAIContracts.API.Conversations.Request.Update(metadata: metadata)).body
    }

    public func delete() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.DeletedConversationResource {
        try await self.contract.conversations.delete(conversationId: self.conversationId).body
    }

    public func getReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Conversations.Reply.GetHeaders, Microsoft.Azure.OpenAI.ConversationResource>
    {
        try await self.contract.conversations.get(conversationId: self.conversationId)
    }

    public func updateReply(
        metadata: JSON? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Conversations.Reply.UpdateHeaders, Microsoft.Azure.OpenAI.ConversationResource> {
        try await self.contract.conversations.update(conversationId: self.conversationId, MicrosoftAzureOpenAIContracts.API.Conversations.Request.Update(metadata: metadata))
    }

    public func deleteReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Conversations.Reply.DeleteHeaders, Microsoft.Azure.OpenAI.DeletedConversationResource>
    {
        try await self.contract.conversations.delete(conversationId: self.conversationId)
    }
}
