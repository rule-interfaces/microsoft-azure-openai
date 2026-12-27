public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path.FineTuning {
    public struct Checkpoints: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
    }
}

extension Microsoft.Azure.OpenAI.Path.FineTuning {
    public var checkpoints: Microsoft.Azure.OpenAI.Path.FineTuning.Checkpoints { .init(contract: contract) }
}
