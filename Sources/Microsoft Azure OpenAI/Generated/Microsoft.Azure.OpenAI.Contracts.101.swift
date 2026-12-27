public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path.Thread {
    public struct Messages: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let threadId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.Thread {
    public var messages: Microsoft.Azure.OpenAI.Path.Thread.Messages { .init(contract: contract, threadId: threadId) }
}

extension Microsoft.Azure.OpenAI.Path.Thread.Messages {
    public func list(
        limit: Int64? = nil,
        order: MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.ListQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil,
        runId: String? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ListMessagesResponse {
        try await self.contract.threads.messages.list(
            threadId: self.threadId,
            MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.ListQuery(limit: limit, order: order, after: after, before: before, runId: runId)
        ).body
    }

    public func create(
        role: MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Create.Role,
        content: MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Create.Content,
        attachments: [Microsoft.Azure.OpenAI.CreateMessageRequestAttachments]? = nil,
        metadata: JSON? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.MessageObject {
        try await self.contract.threads.messages.create(
            threadId: self.threadId,
            MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Create(role: role, content: content, attachments: attachments, metadata: metadata)
        ).body
    }

    public func listReply(
        limit: Int64? = nil,
        order: MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.ListQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil,
        runId: String? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.ListHeaders, Microsoft.Azure.OpenAI.ListMessagesResponse> {
        try await self.contract.threads.messages.list(
            threadId: self.threadId,
            MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.ListQuery(limit: limit, order: order, after: after, before: before, runId: runId)
        )
    }

    public func createReply(
        role: MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Create.Role,
        content: MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Create.Content,
        attachments: [Microsoft.Azure.OpenAI.CreateMessageRequestAttachments]? = nil,
        metadata: JSON? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.CreateHeaders, Microsoft.Azure.OpenAI.MessageObject> {
        try await self.contract.threads.messages.create(
            threadId: self.threadId,
            MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Create(role: role, content: content, attachments: attachments, metadata: metadata)
        )
    }
}
