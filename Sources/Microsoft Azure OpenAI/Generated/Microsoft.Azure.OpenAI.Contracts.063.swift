public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path.FineTuning.FineTunedModelCheckpoint {
    public struct Permissions: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let fineTunedModelCheckpoint: String
    }
}

extension Microsoft.Azure.OpenAI.Path.FineTuning.FineTunedModelCheckpoint {
    public var permissions: Microsoft.Azure.OpenAI.Path.FineTuning.FineTunedModelCheckpoint.Permissions { .init(contract: contract, fineTunedModelCheckpoint: fineTunedModelCheckpoint) }
}

extension Microsoft.Azure.OpenAI.Path.FineTuning.FineTunedModelCheckpoint.Permissions {
    public func list(
        projectId: String? = nil,
        after: String? = nil,
        limit: Int32? = nil,
        order: MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Request.ListQuery.Order? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ListFineTuningCheckpointPermissionResponse {
        try await self.contract.fineTuning.checkpoints.permissions.list(
            fineTunedModelCheckpoint: self.fineTunedModelCheckpoint,
            MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Request.ListQuery(projectId: projectId, after: after, limit: limit, order: order)
        ).body
    }

    public func create(projectIds: [String]) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ListFineTuningCheckpointPermissionResponse {
        try await self.contract.fineTuning.checkpoints.permissions.create(
            fineTunedModelCheckpoint: self.fineTunedModelCheckpoint,
            MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Request.Create(projectIds: projectIds)
        ).body
    }

    public func listReply(
        projectId: String? = nil,
        after: String? = nil,
        limit: Int32? = nil,
        order: MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Request.ListQuery.Order? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply.ListHeaders, Microsoft.Azure.OpenAI.ListFineTuningCheckpointPermissionResponse>
    {
        try await self.contract.fineTuning.checkpoints.permissions.list(
            fineTunedModelCheckpoint: self.fineTunedModelCheckpoint,
            MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Request.ListQuery(projectId: projectId, after: after, limit: limit, order: order)
        )
    }

    public func createReply(
        projectIds: [String]
    ) async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply.CreateHeaders, Microsoft.Azure.OpenAI.ListFineTuningCheckpointPermissionResponse>
    {
        try await self.contract.fineTuning.checkpoints.permissions.create(
            fineTunedModelCheckpoint: self.fineTunedModelCheckpoint,
            MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Request.Create(projectIds: projectIds)
        )
    }
}
