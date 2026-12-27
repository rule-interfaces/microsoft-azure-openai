public import JSON

extension Microsoft.Azure.OpenAI {
    public enum FunctionShellCallOutputOutcomeParam: Hashable, Sendable, JSON.Coded {
        indirect case functionShellCallOutputTimeoutOutcomeParam(Microsoft.Azure.OpenAI.FunctionShellCallOutputTimeoutOutcomeParam)
        indirect case functionShellCallOutputExitOutcomeParam(Microsoft.Azure.OpenAI.FunctionShellCallOutputExitOutcomeParam)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.FunctionShellCallOutputOutcomeParam {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("exit") {
                    return .functionShellCallOutputExitOutcomeParam(try Microsoft.Azure.OpenAI.FunctionShellCallOutputExitOutcomeParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("timeout") {
                    return .functionShellCallOutputTimeoutOutcomeParam(try Microsoft.Azure.OpenAI.FunctionShellCallOutputTimeoutOutcomeParam.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .functionShellCallOutputTimeoutOutcomeParam(let value): try Microsoft.Azure.OpenAI.FunctionShellCallOutputTimeoutOutcomeParam.coder.json(value)
                case .functionShellCallOutputExitOutcomeParam(let value): try Microsoft.Azure.OpenAI.FunctionShellCallOutputExitOutcomeParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
