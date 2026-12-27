public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path.Eval {
    public struct Runs: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let evalId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.Eval {
    public var runs: Microsoft.Azure.OpenAI.Path.Eval.Runs { .init(contract: contract, evalId: evalId) }
}

extension Microsoft.Azure.OpenAI.Path.Eval.Runs {
    public func list(
        after: String? = nil,
        limit: Int32? = nil,
        order: MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.ListQuery.Order? = nil,
        status: MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.ListQuery.Status? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.EvalRunList {
        try await self.contract.evals.runs.list(evalId: self.evalId, MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.ListQuery(after: after, limit: limit, order: order, status: status)).body
    }

    public func create(
        dataSource: MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.Create.DataSource,
        name: String? = nil,
        metadata: JSON? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.EvalRun {
        try await self.contract.evals.runs.create(evalId: self.evalId, MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.Create(dataSource: dataSource, name: name, metadata: metadata)).body
    }

    public func listReply(
        after: String? = nil,
        limit: Int32? = nil,
        order: MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.ListQuery.Order? = nil,
        status: MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.ListQuery.Status? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.ListHeaders, Microsoft.Azure.OpenAI.EvalRunList> {
        try await self.contract.evals.runs.list(evalId: self.evalId, MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.ListQuery(after: after, limit: limit, order: order, status: status))
    }

    public func createReply(
        dataSource: MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.Create.DataSource,
        name: String? = nil,
        metadata: JSON? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.CreateHeaders, Microsoft.Azure.OpenAI.EvalRun> {
        try await self.contract.evals.runs.create(evalId: self.evalId, MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.Create(dataSource: dataSource, name: name, metadata: metadata))
    }
}
