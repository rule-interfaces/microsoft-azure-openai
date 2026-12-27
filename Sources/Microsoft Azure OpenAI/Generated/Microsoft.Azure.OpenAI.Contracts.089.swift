public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path {
    public struct Eval: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let evalId: String
    }
}

extension Microsoft.Azure.OpenAI.Path {
    public func eval(_ evalId: String) -> Microsoft.Azure.OpenAI.Path.Eval { .init(contract: contract, evalId: evalId) }
}

extension Microsoft.Azure.OpenAI.Path.Eval {
    public func get() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.Eval { try await self.contract.evals.get(evalId: self.evalId).body }

    public func update(name: String? = nil, metadata: JSON? = nil) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.Eval {
        try await self.contract.evals.update(evalId: self.evalId, MicrosoftAzureOpenAIContracts.API.Evals.Request.Update(name: name, metadata: metadata)).body
    }

    public func delete() async throws(Microsoft.Azure.OpenAI.Failure) -> MicrosoftAzureOpenAIContracts.API.Evals.Reply.Delete { try await self.contract.evals.delete(evalId: self.evalId).body }

    public func getReply() async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Evals.Reply.GetHeaders, Microsoft.Azure.OpenAI.Eval> {
        try await self.contract.evals.get(evalId: self.evalId)
    }

    public func updateReply(
        name: String? = nil,
        metadata: JSON? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Evals.Reply.UpdateHeaders, Microsoft.Azure.OpenAI.Eval> {
        try await self.contract.evals.update(evalId: self.evalId, MicrosoftAzureOpenAIContracts.API.Evals.Request.Update(name: name, metadata: metadata))
    }

    public func deleteReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Evals.Reply.DeleteHeaders, MicrosoftAzureOpenAIContracts.API.Evals.Reply.Delete>
    {
        try await self.contract.evals.delete(evalId: self.evalId)
    }
}
