public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MicrosoftAzureOpenAIContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var batches: MicrosoftAzureOpenAIContracts.API.Batches { get }
            var chat: MicrosoftAzureOpenAIContracts.API.Chat { get }
            var completions: MicrosoftAzureOpenAIContracts.API.Completions { get }
            var containers: MicrosoftAzureOpenAIContracts.API.Containers { get }
            var conversations: MicrosoftAzureOpenAIContracts.API.Conversations { get }
            var embeddings: MicrosoftAzureOpenAIContracts.API.Embeddings { get }
            var evals: MicrosoftAzureOpenAIContracts.API.Evals { get }
            var files: MicrosoftAzureOpenAIContracts.API.Files { get }
            var fineTuning: MicrosoftAzureOpenAIContracts.API.FineTuning { get }
            var models: MicrosoftAzureOpenAIContracts.API.Models { get }
            var realtime: MicrosoftAzureOpenAIContracts.API.Realtime { get }
            var responses: MicrosoftAzureOpenAIContracts.API.Responses { get }
            var threads: MicrosoftAzureOpenAIContracts.API.Threads { get }
            var vectorStores: MicrosoftAzureOpenAIContracts.API.VectorStores { get }
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API: HTTP.Interface {}
