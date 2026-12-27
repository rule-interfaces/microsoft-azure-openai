public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path {
    public struct Model: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let model: String
    }
}

extension Microsoft.Azure.OpenAI.Path {
    public func model(_ model: String) -> Microsoft.Azure.OpenAI.Path.Model { .init(contract: contract, model: model) }
}

extension Microsoft.Azure.OpenAI.Path.Model {
    public func get() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.Model { try await self.contract.models.get(model: self.model).body }

    public func delete() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.DeleteModelResponse { try await self.contract.models.delete(model: self.model).body }

    public func getReply() async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Models.Reply.GetHeaders, Microsoft.Azure.OpenAI.Model> {
        try await self.contract.models.get(model: self.model)
    }

    public func deleteReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Models.Reply.DeleteHeaders, Microsoft.Azure.OpenAI.DeleteModelResponse>
    {
        try await self.contract.models.delete(model: self.model)
    }
}
