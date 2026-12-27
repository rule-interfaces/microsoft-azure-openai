public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path.Realtime {
    public struct TranscriptionSessions: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
    }
}

extension Microsoft.Azure.OpenAI.Path.Realtime {
    public var transcriptionSessions: Microsoft.Azure.OpenAI.Path.Realtime.TranscriptionSessions { .init(contract: contract) }
}

extension Microsoft.Azure.OpenAI.Path.Realtime.TranscriptionSessions {
    public func create(
        turnDetection: Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateRequestTurnDetection? = nil,
        inputAudioNoiseReduction: Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateRequestInputAudioNoiseReduction? = nil,
        inputAudioFormat: MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Request.Create.InputAudioFormat? = nil,
        inputAudioTranscription: Microsoft.Azure.OpenAI.AudioTranscription? = nil,
        include: [String]? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateResponse {
        try await self.contract.realtime.transcriptionSessions.create(
            MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Request.Create(
                turnDetection: turnDetection,
                inputAudioNoiseReduction: inputAudioNoiseReduction,
                inputAudioFormat: inputAudioFormat,
                inputAudioTranscription: inputAudioTranscription,
                include: include
            )
        ).body
    }

    public func createReply(
        turnDetection: Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateRequestTurnDetection? = nil,
        inputAudioNoiseReduction: Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateRequestInputAudioNoiseReduction? = nil,
        inputAudioFormat: MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Request.Create.InputAudioFormat? = nil,
        inputAudioTranscription: Microsoft.Azure.OpenAI.AudioTranscription? = nil,
        include: [String]? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Reply.CreateHeaders, Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateResponse>
    {
        try await self.contract.realtime.transcriptionSessions.create(
            MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Request.Create(
                turnDetection: turnDetection,
                inputAudioNoiseReduction: inputAudioNoiseReduction,
                inputAudioFormat: inputAudioFormat,
                inputAudioTranscription: inputAudioTranscription,
                include: include
            )
        )
    }
}
