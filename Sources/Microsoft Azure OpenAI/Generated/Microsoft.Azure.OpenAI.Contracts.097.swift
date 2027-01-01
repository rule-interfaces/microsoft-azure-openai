public import Async_Sequence
public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path {
    public struct Response: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let responseId: String
    }
}

extension Microsoft.Azure.OpenAI.Path {
    public func response(_ responseId: String) -> Microsoft.Azure.OpenAI.Path.Response { .init(contract: contract, responseId: responseId) }
}

extension Microsoft.Azure.OpenAI.Path.Response {
    public func get(
        include: [String]? = nil,
        startingAfter: Int32? = nil,
        includeObfuscation: Bool? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get {
        try await self.contract.responses.get(
            responseId: self.responseId,
            MicrosoftAzureOpenAIContracts.API.Responses.Request.GetQuery(include: include, startingAfter: startingAfter, includeObfuscation: includeObfuscation)
        ).body
    }

    public func getStream(
        include: [String]? = nil,
        startingAfter: Int32? = nil,
        includeObfuscation: Bool? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Async.Sequence.Witness<Microsoft.Azure.OpenAI.ResponseStreamEvent, Microsoft.Azure.OpenAI.Failure> {
        try await self.contract.responses.getStream(
            responseId: self.responseId,
            MicrosoftAzureOpenAIContracts.API.Responses.Request.GetQuery(include: include, startingAfter: startingAfter, includeObfuscation: includeObfuscation)
        )
    }

    public func delete() async throws(Microsoft.Azure.OpenAI.Failure) -> MicrosoftAzureOpenAIContracts.API.Responses.Reply.Delete {
        try await self.contract.responses.delete(responseId: self.responseId).body
    }

    public func cancel() async throws(Microsoft.Azure.OpenAI.Failure) -> MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel {
        try await self.contract.responses.cancel(responseId: self.responseId).body
    }

    public func getReply(
        include: [String]? = nil,
        startingAfter: Int32? = nil,
        includeObfuscation: Bool? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Responses.Reply.GetHeaders, MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get> {
        try await self.contract.responses.get(
            responseId: self.responseId,
            MicrosoftAzureOpenAIContracts.API.Responses.Request.GetQuery(include: include, startingAfter: startingAfter, includeObfuscation: includeObfuscation)
        )
    }

    public func deleteReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Responses.Reply.DeleteHeaders, MicrosoftAzureOpenAIContracts.API.Responses.Reply.Delete>
    {
        try await self.contract.responses.delete(responseId: self.responseId)
    }

    public func cancelReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Responses.Reply.CancelHeaders, MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel>
    {
        try await self.contract.responses.cancel(responseId: self.responseId)
    }
}
