public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path {
    public struct Realtime: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
    }
}

extension Microsoft.Azure.OpenAI.Path {
    public var realtime: Microsoft.Azure.OpenAI.Path.Realtime { .init(contract: contract) }
}
