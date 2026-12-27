public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path.FineTuning.Alpha {
    public struct Graders: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
    }
}

extension Microsoft.Azure.OpenAI.Path.FineTuning.Alpha {
    public var graders: Microsoft.Azure.OpenAI.Path.FineTuning.Alpha.Graders { .init(contract: contract) }
}
