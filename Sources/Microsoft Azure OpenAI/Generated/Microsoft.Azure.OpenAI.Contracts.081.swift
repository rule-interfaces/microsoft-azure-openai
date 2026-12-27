public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path {
    public struct Batch: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let batchId: String
    }
}

extension Microsoft.Azure.OpenAI.Path {
    public func batch(_ batchId: String) -> Microsoft.Azure.OpenAI.Path.Batch { .init(contract: contract, batchId: batchId) }
}

extension Microsoft.Azure.OpenAI.Path.Batch {
    public func get() async throws(Microsoft.Azure.OpenAI.Failure) -> MicrosoftAzureOpenAIContracts.API.Batches.Reply.Get { try await self.contract.batches.get(batchId: self.batchId).body }

    public func cancel() async throws(Microsoft.Azure.OpenAI.Failure) -> MicrosoftAzureOpenAIContracts.API.Batches.Reply.Cancel { try await self.contract.batches.cancel(batchId: self.batchId).body }

    public func getReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Batches.Reply.GetHeaders, MicrosoftAzureOpenAIContracts.API.Batches.Reply.Get>
    {
        try await self.contract.batches.get(batchId: self.batchId)
    }

    public func cancelReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Batches.Reply.CancelHeaders, MicrosoftAzureOpenAIContracts.API.Batches.Reply.Cancel>
    {
        try await self.contract.batches.cancel(batchId: self.batchId)
    }
}
