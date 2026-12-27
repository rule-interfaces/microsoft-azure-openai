public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path.FineTuning {
    public struct FineTuningJob: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let fineTuningJobId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.FineTuning {
    public func fineTuningJob(_ fineTuningJobId: String) -> Microsoft.Azure.OpenAI.Path.FineTuning.FineTuningJob { .init(contract: contract, fineTuningJobId: fineTuningJobId) }
}

extension Microsoft.Azure.OpenAI.Path.FineTuning.FineTuningJob {
    public func get() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.FineTuningJob { try await self.contract.fineTuning.jobs.get(fineTuningJobId: self.fineTuningJobId).body }

    public func cancel() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.FineTuningJob {
        try await self.contract.fineTuning.jobs.cancel(fineTuningJobId: self.fineTuningJobId).body
    }

    public func pause() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.FineTuningJob {
        try await self.contract.fineTuning.jobs.pause(fineTuningJobId: self.fineTuningJobId).body
    }

    public func resume() async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.FineTuningJob {
        try await self.contract.fineTuning.jobs.resume(fineTuningJobId: self.fineTuningJobId).body
    }

    public func getReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.GetHeaders, Microsoft.Azure.OpenAI.FineTuningJob>
    {
        try await self.contract.fineTuning.jobs.get(fineTuningJobId: self.fineTuningJobId)
    }

    public func cancelReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.CancelHeaders, Microsoft.Azure.OpenAI.FineTuningJob>
    {
        try await self.contract.fineTuning.jobs.cancel(fineTuningJobId: self.fineTuningJobId)
    }

    public func pauseReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.PauseHeaders, Microsoft.Azure.OpenAI.FineTuningJob>
    {
        try await self.contract.fineTuning.jobs.pause(fineTuningJobId: self.fineTuningJobId)
    }

    public func resumeReply() async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.ResumeHeaders, Microsoft.Azure.OpenAI.FineTuningJob>
    {
        try await self.contract.fineTuning.jobs.resume(fineTuningJobId: self.fineTuningJobId)
    }
}
