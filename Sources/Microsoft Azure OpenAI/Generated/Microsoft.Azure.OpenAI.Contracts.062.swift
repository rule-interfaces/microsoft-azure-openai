public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path.FineTuning {
    public struct FineTunedModelCheckpoint: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let fineTunedModelCheckpoint: String
    }
}

extension Microsoft.Azure.OpenAI.Path.FineTuning {
    public func fineTunedModelCheckpoint(_ fineTunedModelCheckpoint: String) -> Microsoft.Azure.OpenAI.Path.FineTuning.FineTunedModelCheckpoint {
        .init(contract: contract, fineTunedModelCheckpoint: fineTunedModelCheckpoint)
    }
}
