public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum FunctionShellCallItemParamEnvironment: Hashable, Sendable, JSON.Coded {
        indirect case functionShellCallItemParamEnvironmentLocalEnvironmentParam(Microsoft.Azure.OpenAI.FunctionShellCallItemParamEnvironmentLocalEnvironmentParam)
        indirect case functionShellCallItemParamEnvironmentContainerReferenceParam(Microsoft.Azure.OpenAI.FunctionShellCallItemParamEnvironmentContainerReferenceParam)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.FunctionShellCallItemParamEnvironment {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("container_reference") {
                    return .functionShellCallItemParamEnvironmentContainerReferenceParam(
                        try Microsoft.Azure.OpenAI.FunctionShellCallItemParamEnvironmentContainerReferenceParam.coder.parse(json: json)
                    )
                }
                if json.isObject && json["type"] == .string("local") {
                    return .functionShellCallItemParamEnvironmentLocalEnvironmentParam(try Microsoft.Azure.OpenAI.FunctionShellCallItemParamEnvironmentLocalEnvironmentParam.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .functionShellCallItemParamEnvironmentLocalEnvironmentParam(let value): try Microsoft.Azure.OpenAI.FunctionShellCallItemParamEnvironmentLocalEnvironmentParam.coder.json(value)
                case .functionShellCallItemParamEnvironmentContainerReferenceParam(let value): try Microsoft.Azure.OpenAI.FunctionShellCallItemParamEnvironmentContainerReferenceParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
