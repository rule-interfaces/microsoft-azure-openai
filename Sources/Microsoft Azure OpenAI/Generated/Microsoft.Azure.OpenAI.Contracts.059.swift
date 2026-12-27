public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path.FineTuning.Alpha.Graders {
    public struct Validate: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
    }
}

extension Microsoft.Azure.OpenAI.Path.FineTuning.Alpha.Graders {
    public var validate: Microsoft.Azure.OpenAI.Path.FineTuning.Alpha.Graders.Validate { .init(contract: contract) }
}

extension Microsoft.Azure.OpenAI.Path.FineTuning.Alpha.Graders.Validate {
    public func create(
        grader: MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Validate.Request.Create.Grader? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ValidateGraderResponse {
        try await self.contract.fineTuning.alpha.graders.validate.create(MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Validate.Request.Create(grader: grader))
    }
}
