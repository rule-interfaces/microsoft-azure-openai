public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI {
    public struct Path: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API

        public init(_ api: MicrosoftAzureOpenAIContracts.API) { contract = api }
    }
}
