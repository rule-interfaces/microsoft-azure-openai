public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path.FineTuning {
    public struct Alpha: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
    }
}

extension Microsoft.Azure.OpenAI.Path.FineTuning {
    public var alpha: Microsoft.Azure.OpenAI.Path.FineTuning.Alpha { .init(contract: contract) }
}
