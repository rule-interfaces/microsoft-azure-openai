public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path {
    public struct FineTuning: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
    }
}

extension Microsoft.Azure.OpenAI.Path {
    public var fineTuning: Microsoft.Azure.OpenAI.Path.FineTuning { .init(contract: contract) }
}
