public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum FunctionShellToolParamEnvironment: Hashable, Sendable, JSON.Coded {
        indirect case functionShellToolParamEnvironmentLocalEnvironmentParam(Microsoft.Azure.OpenAI.FunctionShellToolParamEnvironmentLocalEnvironmentParam)
        indirect case functionShellToolParamEnvironmentContainerReferenceParam(Microsoft.Azure.OpenAI.FunctionShellToolParamEnvironmentContainerReferenceParam)
        indirect case containerAutoParam(Microsoft.Azure.OpenAI.ContainerAutoParam)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.FunctionShellToolParamEnvironment {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("container_reference") {
                    return .functionShellToolParamEnvironmentContainerReferenceParam(try Microsoft.Azure.OpenAI.FunctionShellToolParamEnvironmentContainerReferenceParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("local") {
                    return .functionShellToolParamEnvironmentLocalEnvironmentParam(try Microsoft.Azure.OpenAI.FunctionShellToolParamEnvironmentLocalEnvironmentParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("container_auto") { return .containerAutoParam(try Microsoft.Azure.OpenAI.ContainerAutoParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .functionShellToolParamEnvironmentLocalEnvironmentParam(let value): try Microsoft.Azure.OpenAI.FunctionShellToolParamEnvironmentLocalEnvironmentParam.coder.json(value)
                case .functionShellToolParamEnvironmentContainerReferenceParam(let value): try Microsoft.Azure.OpenAI.FunctionShellToolParamEnvironmentContainerReferenceParam.coder.json(value)
                case .containerAutoParam(let value): try Microsoft.Azure.OpenAI.ContainerAutoParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
