public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Graders: Graders.Interface, Sendable {
        public protocol Interface {
            var run: MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Run { get }
            var validate: MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Validate { get }
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders: HTTP.Interface {}
