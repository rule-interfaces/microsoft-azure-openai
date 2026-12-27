public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path.Eval {
    public struct Run: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let evalId: String
        package let runId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.Eval {
    public func run(_ runId: String) -> Microsoft.Azure.OpenAI.Path.Eval.Run { .init(contract: contract, evalId: evalId, runId: runId) }
}

extension Microsoft.Azure.OpenAI.Path.Eval.Run {
    public func get() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.EvalRun { try await self.contract.evals.runs.get(evalId: self.evalId, runId: self.runId).body }

    public func cancel() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.EvalRun { try await self.contract.evals.runs.cancel(evalId: self.evalId, runId: self.runId).body }

    public func delete() async throws(Microsoft.Azure.OpenAI.Failure) -> MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.Delete {
        try await self.contract.evals.runs.delete(evalId: self.evalId, runId: self.runId).body
    }

    public func getReply() async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.GetHeaders, Microsoft.Azure.OpenAI.EvalRun> {
        try await self.contract.evals.runs.get(evalId: self.evalId, runId: self.runId)
    }

    public func cancelReply() async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.CancelHeaders, Microsoft.Azure.OpenAI.EvalRun> {
        try await self.contract.evals.runs.cancel(evalId: self.evalId, runId: self.runId)
    }

    public func deleteReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.DeleteHeaders, MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.Delete>
    {
        try await self.contract.evals.runs.delete(evalId: self.evalId, runId: self.runId)
    }
}
