public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path.Realtime {
    public struct Sessions: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
    }
}

extension Microsoft.Azure.OpenAI.Path.Realtime {
    public var sessions: Microsoft.Azure.OpenAI.Path.Realtime.Sessions { .init(contract: contract) }
}

extension Microsoft.Azure.OpenAI.Path.Realtime.Sessions {
    public func create(
        clientSecret: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestClientSecret,
        modalities: [MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create.Modalities]? = nil,
        instructions: String? = nil,
        voice: Microsoft.Azure.OpenAI.VoiceIdsOrCustomVoice? = nil,
        inputAudioFormat: String? = nil,
        outputAudioFormat: String? = nil,
        inputAudioTranscription: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestInputAudioTranscription? = nil,
        speed: Double? = nil,
        tracing: MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create.Tracing? = nil,
        turnDetection: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestTurnDetection? = nil,
        tools: [Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestTools]? = nil,
        toolChoice: String? = nil,
        temperature: Double? = nil,
        maxResponseOutputTokens: MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create.MaxResponseOutputTokens? = nil,
        truncation: Microsoft.Azure.OpenAI.RealtimeTruncation? = nil,
        prompt: Microsoft.Azure.OpenAI.Prompt? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse {
        try await self.contract.realtime.sessions.create(
            MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create(
                clientSecret: clientSecret,
                modalities: modalities,
                instructions: instructions,
                voice: voice,
                inputAudioFormat: inputAudioFormat,
                outputAudioFormat: outputAudioFormat,
                inputAudioTranscription: inputAudioTranscription,
                speed: speed,
                tracing: tracing,
                turnDetection: turnDetection,
                tools: tools,
                toolChoice: toolChoice,
                temperature: temperature,
                maxResponseOutputTokens: maxResponseOutputTokens,
                truncation: truncation,
                prompt: prompt
            )
        ).body
    }

    public func createReply(
        clientSecret: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestClientSecret,
        modalities: [MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create.Modalities]? = nil,
        instructions: String? = nil,
        voice: Microsoft.Azure.OpenAI.VoiceIdsOrCustomVoice? = nil,
        inputAudioFormat: String? = nil,
        outputAudioFormat: String? = nil,
        inputAudioTranscription: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestInputAudioTranscription? = nil,
        speed: Double? = nil,
        tracing: MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create.Tracing? = nil,
        turnDetection: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestTurnDetection? = nil,
        tools: [Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestTools]? = nil,
        toolChoice: String? = nil,
        temperature: Double? = nil,
        maxResponseOutputTokens: MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create.MaxResponseOutputTokens? = nil,
        truncation: Microsoft.Azure.OpenAI.RealtimeTruncation? = nil,
        prompt: Microsoft.Azure.OpenAI.Prompt? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Reply.CreateHeaders, Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse>
    {
        try await self.contract.realtime.sessions.create(
            MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create(
                clientSecret: clientSecret,
                modalities: modalities,
                instructions: instructions,
                voice: voice,
                inputAudioFormat: inputAudioFormat,
                outputAudioFormat: outputAudioFormat,
                inputAudioTranscription: inputAudioTranscription,
                speed: speed,
                tracing: tracing,
                turnDetection: turnDetection,
                tools: tools,
                toolChoice: toolChoice,
                temperature: temperature,
                maxResponseOutputTokens: maxResponseOutputTokens,
                truncation: truncation,
                prompt: prompt
            )
        )
    }
}
