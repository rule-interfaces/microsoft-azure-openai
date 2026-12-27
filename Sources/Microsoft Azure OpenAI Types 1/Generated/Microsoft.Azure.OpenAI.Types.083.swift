public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerNetworkPolicyAllowlistParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ContainerNetworkPolicyAllowlistParam.TypeValue
        public var allowedDomains: [String]

        public init(allowedDomains: [String]) {
            self.allowedDomains = allowedDomains
            self.type = .allowlist
        }

        private init(type: Microsoft.Azure.OpenAI.ContainerNetworkPolicyAllowlistParam.TypeValue, allowedDomains: [String]) {
            self.type = type
            self.allowedDomains = allowedDomains
        }
    }
}

extension Microsoft.Azure.OpenAI.ContainerNetworkPolicyAllowlistParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ContainerNetworkPolicyAllowlistParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allowlist
    }
}
