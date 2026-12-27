public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MicrosoftAzureOpenAIContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            var completions: MicrosoftAzureOpenAIContracts.API.Chat.Completions { get }
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Chat: HTTP.Interface {}
