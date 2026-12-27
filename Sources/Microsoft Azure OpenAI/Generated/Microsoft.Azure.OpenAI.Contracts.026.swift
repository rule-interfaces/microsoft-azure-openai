public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MicrosoftAzureOpenAIContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FineTuning: FineTuning.Interface, Sendable {
        public protocol Interface {
            var alpha: MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha { get }
            var checkpoints: MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints { get }
            var jobs: MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs { get }
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning: HTTP.Interface {}
