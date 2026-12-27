public import JSON
public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path.FineTuning.Alpha.Graders {
    public struct Run: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
    }
}

extension Microsoft.Azure.OpenAI.Path.FineTuning.Alpha.Graders {
    public var run: Microsoft.Azure.OpenAI.Path.FineTuning.Alpha.Graders.Run { .init(contract: contract) }
}

extension Microsoft.Azure.OpenAI.Path.FineTuning.Alpha.Graders.Run {
    public func create(
        grader: MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Run.Request.Create.Grader,
        modelSample: String,
        item: JSON? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.RunGraderResponse {
        try await self.contract.fineTuning.alpha.graders.run.create(MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Run.Request.Create(grader: grader, modelSample: modelSample, item: item))
    }
}
