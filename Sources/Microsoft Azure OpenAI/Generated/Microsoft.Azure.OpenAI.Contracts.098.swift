public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path.Response {
    public struct InputItems: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let responseId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.Response {
    public var inputItems: Microsoft.Azure.OpenAI.Path.Response.InputItems { .init(contract: contract, responseId: responseId) }
}

extension Microsoft.Azure.OpenAI.Path.Response.InputItems {
    public func list(
        limit: Int32? = nil,
        order: MicrosoftAzureOpenAIContracts.API.Responses.InputItems.Request.ListQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ResponseItemList {
        try await self.contract.responses.inputItems.list(
            responseId: self.responseId,
            MicrosoftAzureOpenAIContracts.API.Responses.InputItems.Request.ListQuery(limit: limit, order: order, after: after, before: before)
        ).body
    }

    public func listReply(
        limit: Int32? = nil,
        order: MicrosoftAzureOpenAIContracts.API.Responses.InputItems.Request.ListQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Responses.InputItems.Reply.ListHeaders, Microsoft.Azure.OpenAI.ResponseItemList> {
        try await self.contract.responses.inputItems.list(
            responseId: self.responseId,
            MicrosoftAzureOpenAIContracts.API.Responses.InputItems.Request.ListQuery(limit: limit, order: order, after: after, before: before)
        )
    }
}
