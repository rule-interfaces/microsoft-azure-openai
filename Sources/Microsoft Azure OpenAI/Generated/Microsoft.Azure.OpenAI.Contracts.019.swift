public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MicrosoftAzureOpenAIContracts.API.FineTuning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alpha: Alpha.Interface, Sendable {
        public protocol Interface {
            var graders: MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders { get }
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha: HTTP.Interface {}
