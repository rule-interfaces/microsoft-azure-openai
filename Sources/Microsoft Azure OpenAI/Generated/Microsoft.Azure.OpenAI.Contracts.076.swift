public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path.Realtime {
    public struct Call: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
        package let callId: String
    }
}

extension Microsoft.Azure.OpenAI.Path.Realtime {
    public func call(_ callId: String) -> Microsoft.Azure.OpenAI.Path.Realtime.Call { .init(contract: contract, callId: callId) }
}

extension Microsoft.Azure.OpenAI.Path.Realtime.Call {
    public func accept(
        outputModalities: [MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.OutputModalities]? = nil,
        model: String? = nil,
        instructions: String? = nil,
        audio: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGAAudio? = nil,
        include: [String]? = nil,
        tracing: MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.Tracing? = nil,
        tools: [MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.Tools]? = nil,
        toolChoice: MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.ToolChoice? = nil,
        parallelToolCalls: Bool? = nil,
        reasoning: Microsoft.Azure.OpenAI.RealtimeReasoning? = nil,
        maxOutputTokens: MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.MaxOutputTokens? = nil,
        truncation: Microsoft.Azure.OpenAI.RealtimeTruncation? = nil,
        prompt: Microsoft.Azure.OpenAI.Prompt? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) {
        try await self.contract.realtime.calls.accept(
            callId: self.callId,
            MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept(
                outputModalities: outputModalities,
                model: model,
                instructions: instructions,
                audio: audio,
                include: include,
                tracing: tracing,
                tools: tools,
                toolChoice: toolChoice,
                parallelToolCalls: parallelToolCalls,
                reasoning: reasoning,
                maxOutputTokens: maxOutputTokens,
                truncation: truncation,
                prompt: prompt
            )
        )
    }

    public func hangup() async throws(Microsoft.Azure.OpenAI.Failure) { try await self.contract.realtime.calls.hangup(callId: self.callId) }

    public func refer(targetUri: String) async throws(Microsoft.Azure.OpenAI.Failure) {
        try await self.contract.realtime.calls.refer(callId: self.callId, MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Refer(targetUri: targetUri))
    }

    public func reject(statusCode: Int64? = nil) async throws(Microsoft.Azure.OpenAI.Failure) {
        try await self.contract.realtime.calls.reject(callId: self.callId, MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Reject(statusCode: statusCode))
    }
}
