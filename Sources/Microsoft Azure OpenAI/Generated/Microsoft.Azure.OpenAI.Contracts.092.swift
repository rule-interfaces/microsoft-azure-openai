public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path.Eval.Run {
    public struct OutputItems: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let evalId: String
        package let runId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.Eval.Run {
    public var outputItems: Microsoft.Azure.OpenAI.Path.Eval.Run.OutputItems { .init(contract: contract, evalId: evalId, runId: runId) }
}

extension Microsoft.Azure.OpenAI.Path.Eval.Run.OutputItems {
    public func list(
        after: String? = nil,
        limit: Int32? = nil,
        status: MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Request.ListQuery.Status? = nil,
        order: MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Request.ListQuery.Order? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.EvalRunOutputItemList {
        try await self.contract.evals.runs.outputItems.list(
            evalId: self.evalId,
            runId: self.runId,
            MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Request.ListQuery(after: after, limit: limit, status: status, order: order)
        ).body
    }

    public func listReply(
        after: String? = nil,
        limit: Int32? = nil,
        status: MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Request.ListQuery.Status? = nil,
        order: MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Request.ListQuery.Order? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Reply.ListHeaders, Microsoft.Azure.OpenAI.EvalRunOutputItemList> {
        try await self.contract.evals.runs.outputItems.list(
            evalId: self.evalId,
            runId: self.runId,
            MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Request.ListQuery(after: after, limit: limit, status: status, order: order)
        )
    }
}
