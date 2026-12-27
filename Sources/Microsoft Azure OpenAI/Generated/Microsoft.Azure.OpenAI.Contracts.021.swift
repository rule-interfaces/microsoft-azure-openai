public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MicrosoftAzureOpenAIContracts.API.FineTuning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Checkpoints: Checkpoints.Interface, Sendable {
        public protocol Interface {
            var permissions: MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions { get }
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints: HTTP.Interface {}
