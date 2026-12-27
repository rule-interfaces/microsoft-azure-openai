public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path.Eval.Run {
    public struct OutputItem: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let evalId: String
        package let runId: String
        package let outputItemId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.Eval.Run {
    public func outputItem(_ outputItemId: String) -> Microsoft.Azure.OpenAI.Path.Eval.Run.OutputItem { .init(contract: contract, evalId: evalId, runId: runId, outputItemId: outputItemId) }
}

extension Microsoft.Azure.OpenAI.Path.Eval.Run.OutputItem {
    public func get() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.EvalRunOutputItem {
        try await self.contract.evals.runs.outputItems.get(evalId: self.evalId, runId: self.runId, outputItemId: self.outputItemId).body
    }

    public func getReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Reply.GetHeaders, Microsoft.Azure.OpenAI.EvalRunOutputItem>
    {
        try await self.contract.evals.runs.outputItems.get(evalId: self.evalId, runId: self.runId, outputItemId: self.outputItemId)
    }
}
