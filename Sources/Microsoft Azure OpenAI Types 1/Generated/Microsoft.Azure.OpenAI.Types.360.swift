public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionShellCallItemParamEnvironmentContainerReferenceParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.FunctionShellCallItemParamEnvironmentContainerReferenceParam.TypeValue
        public var containerId: String

        public init(containerId: String) {
            self.containerId = containerId
            self.type = .containerReference
        }

        private init(type: Microsoft.Azure.OpenAI.FunctionShellCallItemParamEnvironmentContainerReferenceParam.TypeValue, containerId: String) {
            self.type = type
            self.containerId = containerId
        }
    }
}

extension Microsoft.Azure.OpenAI.FunctionShellCallItemParamEnvironmentContainerReferenceParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.FunctionShellCallItemParamEnvironmentContainerReferenceParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containerReference = "container_reference"
    }
}
