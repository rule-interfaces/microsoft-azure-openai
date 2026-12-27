public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path {
    public struct Models: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
    }
}

extension Microsoft.Azure.OpenAI.Path {
    public var models: Microsoft.Azure.OpenAI.Path.Models { .init(contract: contract) }
}

extension Microsoft.Azure.OpenAI.Path.Models {
    public func list() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ListModelsResponse { try await self.contract.models.list().body }

    public func listReply() async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Models.Reply.ListHeaders, Microsoft.Azure.OpenAI.ListModelsResponse> {
        try await self.contract.models.list()
    }
}
