public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path.FineTuning {
    public struct Jobs: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
    }
}

extension Microsoft.Azure.OpenAI.Path.FineTuning {
    public var jobs: Microsoft.Azure.OpenAI.Path.FineTuning.Jobs { .init(contract: contract) }
}

extension Microsoft.Azure.OpenAI.Path.FineTuning.Jobs {
    public func list(after: String? = nil, limit: Int32? = nil) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ListPaginatedFineTuningJobsResponse {
        try await self.contract.fineTuning.jobs.list(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Request.ListQuery(after: after, limit: limit)).body
    }

    public func create(
        model: MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Request.Create.Model,
        trainingFile: String,
        hyperparameters: Microsoft.Azure.OpenAI.CreateFineTuningJobRequestHyperparameters? = nil,
        suffix: String? = nil,
        validationFile: String? = nil,
        integrations: [Microsoft.Azure.OpenAI.CreateFineTuningJobRequestIntegrations]? = nil,
        seed: Int64? = nil,
        method: Microsoft.Azure.OpenAI.FineTuneMethod? = nil,
        metadata: JSON? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.FineTuningJob {
        try await self.contract.fineTuning.jobs.create(
            MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Request.Create(
                model: model,
                trainingFile: trainingFile,
                hyperparameters: hyperparameters,
                suffix: suffix,
                validationFile: validationFile,
                integrations: integrations,
                seed: seed,
                method: method,
                metadata: metadata
            )
        ).body
    }

    public func listReply(
        after: String? = nil,
        limit: Int32? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.ListHeaders, Microsoft.Azure.OpenAI.ListPaginatedFineTuningJobsResponse>
    {
        try await self.contract.fineTuning.jobs.list(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Request.ListQuery(after: after, limit: limit))
    }

    public func createReply(
        model: MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Request.Create.Model,
        trainingFile: String,
        hyperparameters: Microsoft.Azure.OpenAI.CreateFineTuningJobRequestHyperparameters? = nil,
        suffix: String? = nil,
        validationFile: String? = nil,
        integrations: [Microsoft.Azure.OpenAI.CreateFineTuningJobRequestIntegrations]? = nil,
        seed: Int64? = nil,
        method: Microsoft.Azure.OpenAI.FineTuneMethod? = nil,
        metadata: JSON? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.CreateHeaders, Microsoft.Azure.OpenAI.FineTuningJob> {
        try await self.contract.fineTuning.jobs.create(
            MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Request.Create(
                model: model,
                trainingFile: trainingFile,
                hyperparameters: hyperparameters,
                suffix: suffix,
                validationFile: validationFile,
                integrations: integrations,
                seed: seed,
                method: method,
                metadata: metadata
            )
        )
    }
}
