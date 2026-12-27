public import HTTP
public import HTTP_Router_Reply
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI.Path.Realtime {
    public struct ClientSecrets: Sendable {
        package let contract: MicrosoftAzureOpenAIContracts.API
    }
}

extension Microsoft.Azure.OpenAI.Path.Realtime {
    public var clientSecrets: Microsoft.Azure.OpenAI.Path.Realtime.ClientSecrets { .init(contract: contract) }
}

extension Microsoft.Azure.OpenAI.Path.Realtime.ClientSecrets {
    public func create(
        expiresAfter: Microsoft.Azure.OpenAI.RealtimeCreateClientSecretRequestExpiresAfter? = nil,
        session: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestUnion? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.RealtimeCreateClientSecretResponse {
        try await self.contract.realtime.clientSecrets.create(MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets.Request.Create(expiresAfter: expiresAfter, session: session)).body
    }

    public func createReply(
        expiresAfter: Microsoft.Azure.OpenAI.RealtimeCreateClientSecretRequestExpiresAfter? = nil,
        session: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestUnion? = nil
    ) async throws(Microsoft.Azure.OpenAI.Failure)
        -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets.Reply.CreateHeaders, Microsoft.Azure.OpenAI.RealtimeCreateClientSecretResponse>
    {
        try await self.contract.realtime.clientSecrets.create(MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets.Request.Create(expiresAfter: expiresAfter, session: session))
    }
}
