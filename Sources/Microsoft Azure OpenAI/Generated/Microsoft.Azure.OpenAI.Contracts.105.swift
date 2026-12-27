public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path.Thread {
    public struct Message: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let threadId: String
        package let messageId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.Thread {
    public func message(_ messageId: String) -> Microsoft.Azure.OpenAI.Path.Thread.Message { .init(contract: contract, threadId: threadId, messageId: messageId) }
}

extension Microsoft.Azure.OpenAI.Path.Thread.Message {
    public func get() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.MessageObject {
        try await self.contract.threads.messages.get(threadId: self.threadId, messageId: self.messageId).body
    }

    public func update(metadata: JSON? = nil) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.MessageObject {
        try await self.contract.threads.messages.update(threadId: self.threadId, messageId: self.messageId, MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Update(metadata: metadata)).body
    }

    public func delete() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.DeleteMessageResponse {
        try await self.contract.threads.messages.delete(threadId: self.threadId, messageId: self.messageId).body
    }

    public func getReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.GetHeaders, Microsoft.Azure.OpenAI.MessageObject>
    {
        try await self.contract.threads.messages.get(threadId: self.threadId, messageId: self.messageId)
    }

    public func updateReply(
        metadata: JSON? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.UpdateHeaders, Microsoft.Azure.OpenAI.MessageObject> {
        try await self.contract.threads.messages.update(threadId: self.threadId, messageId: self.messageId, MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Update(metadata: metadata))
    }

    public func deleteReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.DeleteHeaders, Microsoft.Azure.OpenAI.DeleteMessageResponse>
    {
        try await self.contract.threads.messages.delete(threadId: self.threadId, messageId: self.messageId)
    }
}
