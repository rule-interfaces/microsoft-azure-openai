public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MicrosoftAzureOpenAIContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Realtime: Realtime.Interface, Sendable {
        public protocol Interface {
            var calls: MicrosoftAzureOpenAIContracts.API.Realtime.Calls { get }
            var clientSecrets: MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets { get }
            var sessions: MicrosoftAzureOpenAIContracts.API.Realtime.Sessions { get }
            var transcriptionSessions: MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions { get }
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime: HTTP.Interface {}
