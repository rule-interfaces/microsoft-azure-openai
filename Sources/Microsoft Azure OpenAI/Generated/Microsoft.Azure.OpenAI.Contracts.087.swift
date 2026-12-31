public import Form
public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path.Conversation {
    public struct Items: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let conversationId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.Conversation {
    public var items: Microsoft.Azure.OpenAI.Path.Conversation.Items { .init(contract: contract, conversationId: conversationId) }
}

extension Microsoft.Azure.OpenAI.Path.Conversation.Items {
    public func list(
        limit: Int32? = nil,
        order: MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.ListQuery.Order? = nil,
        after: String? = nil,
        include: Microsoft.Azure.OpenAI.Joined<String>? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ConversationItemList {
        try await self.contract.conversations.items.list(
            conversationId: self.conversationId,
            MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.ListQuery(limit: limit, order: order, after: after, include: include)
        ).body
    }

    public func create(
        items: [Microsoft.Azure.OpenAI.InputItem],
        include: Microsoft.Azure.OpenAI.Joined<String>? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ConversationItemList {
        try await self.contract.conversations.items.create(
            conversationId: self.conversationId,
            MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.CreateQuery(include: include),
            MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.Create(items: items)
        ).body
    }

    public func listReply(
        limit: Int32? = nil,
        order: MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.ListQuery.Order? = nil,
        after: String? = nil,
        include: Microsoft.Azure.OpenAI.Joined<String>? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.ListHeaders, Microsoft.Azure.OpenAI.ConversationItemList> {
        try await self.contract.conversations.items.list(
            conversationId: self.conversationId,
            MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.ListQuery(limit: limit, order: order, after: after, include: include)
        )
    }

    public func createReply(
        items: [Microsoft.Azure.OpenAI.InputItem],
        include: Microsoft.Azure.OpenAI.Joined<String>? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.CreateHeaders, Microsoft.Azure.OpenAI.ConversationItemList> {
        try await self.contract.conversations.items.create(
            conversationId: self.conversationId,
            MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.CreateQuery(include: include),
            MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.Create(items: items)
        )
    }
}
