public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path.FineTuning.FineTunedModelCheckpoint {
    public struct Permission: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let fineTunedModelCheckpoint: String
        package let permissionId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.FineTuning.FineTunedModelCheckpoint {
    public func permission(_ permissionId: String) -> Microsoft.Azure.OpenAI.Path.FineTuning.FineTunedModelCheckpoint.Permission {
        .init(contract: contract, fineTunedModelCheckpoint: fineTunedModelCheckpoint, permissionId: permissionId)
    }
}

extension Microsoft.Azure.OpenAI.Path.FineTuning.FineTunedModelCheckpoint.Permission {
    public func delete() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.DeleteFineTuningCheckpointPermissionResponse {
        try await self.contract.fineTuning.checkpoints.permissions.delete(fineTunedModelCheckpoint: self.fineTunedModelCheckpoint, permissionId: self.permissionId).body
    }

    public func deleteReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply.DeleteHeaders, Microsoft.Azure.OpenAI.DeleteFineTuningCheckpointPermissionResponse>
    {
        try await self.contract.fineTuning.checkpoints.permissions.delete(fineTunedModelCheckpoint: self.fineTunedModelCheckpoint, permissionId: self.permissionId)
    }
}
