public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path {
    public struct Evals: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
    }
}

extension Microsoft.Azure.OpenAI.Path {
    public var evals: Microsoft.Azure.OpenAI.Path.Evals { .init(contract: contract) }
}

extension Microsoft.Azure.OpenAI.Path.Evals {
    public func list(
        after: String? = nil,
        limit: Int32? = nil,
        order: MicrosoftAzureOpenAIContracts.API.Evals.Request.ListQuery.Order? = nil,
        orderBy: MicrosoftAzureOpenAIContracts.API.Evals.Request.ListQuery.OrderBy? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.EvalList {
        try await self.contract.evals.list(MicrosoftAzureOpenAIContracts.API.Evals.Request.ListQuery(after: after, limit: limit, order: order, orderBy: orderBy)).body
    }

    public func create(
        statusCode: Double,
        dataSourceConfig: MicrosoftAzureOpenAIContracts.API.Evals.Request.Create.DataSourceConfig,
        testingCriteria: [MicrosoftAzureOpenAIContracts.API.Evals.Request.Create.TestingCriteria],
        name: String? = nil,
        metadata: JSON? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.Eval {
        try await self.contract.evals.create(
            MicrosoftAzureOpenAIContracts.API.Evals.Request.Create(statusCode: statusCode, dataSourceConfig: dataSourceConfig, testingCriteria: testingCriteria, name: name, metadata: metadata)
        ).body
    }

    public func listReply(
        after: String? = nil,
        limit: Int32? = nil,
        order: MicrosoftAzureOpenAIContracts.API.Evals.Request.ListQuery.Order? = nil,
        orderBy: MicrosoftAzureOpenAIContracts.API.Evals.Request.ListQuery.OrderBy? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Evals.Reply.ListHeaders, Microsoft.Azure.OpenAI.EvalList> {
        try await self.contract.evals.list(MicrosoftAzureOpenAIContracts.API.Evals.Request.ListQuery(after: after, limit: limit, order: order, orderBy: orderBy))
    }

    public func createReply(
        statusCode: Double,
        dataSourceConfig: MicrosoftAzureOpenAIContracts.API.Evals.Request.Create.DataSourceConfig,
        testingCriteria: [MicrosoftAzureOpenAIContracts.API.Evals.Request.Create.TestingCriteria],
        name: String? = nil,
        metadata: JSON? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Evals.Reply.CreateHeaders, Microsoft.Azure.OpenAI.Eval> {
        try await self.contract.evals.create(
            MicrosoftAzureOpenAIContracts.API.Evals.Request.Create(statusCode: statusCode, dataSourceConfig: dataSourceConfig, testingCriteria: testingCriteria, name: name, metadata: metadata)
        )
    }
}
