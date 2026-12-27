public import Byte
public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types

extension Microsoft.Azure.OpenAI.Path.Realtime {
    public struct Calls: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
    }
}

extension Microsoft.Azure.OpenAI.Path.Realtime {
    public var calls: Microsoft.Azure.OpenAI.Path.Realtime.Calls { .init(contract: contract) }
}

extension Microsoft.Azure.OpenAI.Path.Realtime.Calls {
    public func create(sdp: String, session: Microsoft.Azure.OpenAI.Encoded<Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA>? = nil) async throws(Microsoft.Azure.OpenAI.Failure) -> [Byte] {
        try await self.contract.realtime.calls.create(MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Create(sdp: sdp, session: session)).body
    }

    public func createReply(
        sdp: String,
        session: Microsoft.Azure.OpenAI.Encoded<Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA>? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Reply.CreateHeaders, [Byte]> {
        try await self.contract.realtime.calls.create(MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Create(sdp: sdp, session: session))
    }
}
