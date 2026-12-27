public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path {
    public struct Thread: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let threadId: String
    }
}

extension Microsoft.Azure.OpenAI.Path {
    public func thread(_ threadId: String) -> Microsoft.Azure.OpenAI.Path.Thread { .init(contract: contract, threadId: threadId) }
}

extension Microsoft.Azure.OpenAI.Path.Thread {
    public func get() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ThreadObject { try await self.contract.threads.get(threadId: self.threadId).body }

    public func update(
        toolResources: Microsoft.Azure.OpenAI.ModifyThreadRequestToolResources? = nil,
        metadata: JSON? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ThreadObject {
        try await self.contract.threads.update(threadId: self.threadId, MicrosoftAzureOpenAIContracts.API.Threads.Request.Update(toolResources: toolResources, metadata: metadata)).body
    }

    public func delete() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.DeleteThreadResponse { try await self.contract.threads.delete(threadId: self.threadId).body }

    public func getReply() async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Threads.Reply.GetHeaders, Microsoft.Azure.OpenAI.ThreadObject> {
        try await self.contract.threads.get(threadId: self.threadId)
    }

    public func updateReply(
        toolResources: Microsoft.Azure.OpenAI.ModifyThreadRequestToolResources? = nil,
        metadata: JSON? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Threads.Reply.UpdateHeaders, Microsoft.Azure.OpenAI.ThreadObject> {
        try await self.contract.threads.update(threadId: self.threadId, MicrosoftAzureOpenAIContracts.API.Threads.Request.Update(toolResources: toolResources, metadata: metadata))
    }

    public func deleteReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Threads.Reply.DeleteHeaders, Microsoft.Azure.OpenAI.DeleteThreadResponse>
    {
        try await self.contract.threads.delete(threadId: self.threadId)
    }
}
