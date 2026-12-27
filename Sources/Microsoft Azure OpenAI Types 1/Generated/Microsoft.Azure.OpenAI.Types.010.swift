public import JSON

extension Microsoft.Azure.OpenAI {
    public enum ContainerNetworkPolicyParam: Hashable, Sendable, JSON.Coded {
        indirect case containerNetworkPolicyDisabledParam(Microsoft.Azure.OpenAI.ContainerNetworkPolicyDisabledParam)
        indirect case containerNetworkPolicyAllowlistParam(Microsoft.Azure.OpenAI.ContainerNetworkPolicyAllowlistParam)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.ContainerNetworkPolicyParam {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("allowlist") {
                    return .containerNetworkPolicyAllowlistParam(try Microsoft.Azure.OpenAI.ContainerNetworkPolicyAllowlistParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("disabled") {
                    return .containerNetworkPolicyDisabledParam(try Microsoft.Azure.OpenAI.ContainerNetworkPolicyDisabledParam.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .containerNetworkPolicyDisabledParam(let value): try Microsoft.Azure.OpenAI.ContainerNetworkPolicyDisabledParam.coder.json(value)
                case .containerNetworkPolicyAllowlistParam(let value): try Microsoft.Azure.OpenAI.ContainerNetworkPolicyAllowlistParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
