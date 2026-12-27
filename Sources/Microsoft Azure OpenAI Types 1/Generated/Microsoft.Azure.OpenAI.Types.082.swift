public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerNetworkPolicyDisabledParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ContainerNetworkPolicyDisabledParam.TypeValue

        public init() {
            self.type = .disabled
        }

        private init(type: Microsoft.Azure.OpenAI.ContainerNetworkPolicyDisabledParam.TypeValue) {
            self.type = type
        }
    }
}

extension Microsoft.Azure.OpenAI.ContainerNetworkPolicyDisabledParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ContainerNetworkPolicyDisabledParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}
