public import Form
public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path.Conversation {
    public struct Item: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let conversationId: String
        package let itemId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.Conversation {
    public func item(_ itemId: String) -> Microsoft.Azure.OpenAI.Path.Conversation.Item { .init(contract: contract, conversationId: conversationId, itemId: itemId) }
}

extension Microsoft.Azure.OpenAI.Path.Conversation.Item {
    public func get(include: Microsoft.Azure.OpenAI.Joined<String>? = nil) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ConversationItem {
        try await self.contract.conversations.items.get(
            conversationId: self.conversationId,
            itemId: self.itemId,
            MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.GetQuery(include: include)
        ).body
    }

    public func delete() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ConversationResource {
        try await self.contract.conversations.items.delete(conversationId: self.conversationId, itemId: self.itemId).body
    }

    public func getReply(
        include: Microsoft.Azure.OpenAI.Joined<String>? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.GetHeaders, Microsoft.Azure.OpenAI.ConversationItem> {
        try await self.contract.conversations.items.get(
            conversationId: self.conversationId,
            itemId: self.itemId,
            MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.GetQuery(include: include)
        )
    }

    public func deleteReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.DeleteHeaders, Microsoft.Azure.OpenAI.ConversationResource>
    {
        try await self.contract.conversations.items.delete(conversationId: self.conversationId, itemId: self.itemId)
    }
}
