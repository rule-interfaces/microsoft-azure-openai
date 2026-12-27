public import JSON

extension Microsoft.Azure.OpenAI {
    public enum FunctionShellCallOutputOutcome: Hashable, Sendable, JSON.Coded {
        indirect case functionShellCallOutputTimeoutOutcome(Microsoft.Azure.OpenAI.FunctionShellCallOutputTimeoutOutcome)
        indirect case functionShellCallOutputExitOutcome(Microsoft.Azure.OpenAI.FunctionShellCallOutputExitOutcome)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.FunctionShellCallOutputOutcome {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("exit") {
                    return .functionShellCallOutputExitOutcome(try Microsoft.Azure.OpenAI.FunctionShellCallOutputExitOutcome.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("timeout") {
                    return .functionShellCallOutputTimeoutOutcome(try Microsoft.Azure.OpenAI.FunctionShellCallOutputTimeoutOutcome.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .functionShellCallOutputTimeoutOutcome(let value): try Microsoft.Azure.OpenAI.FunctionShellCallOutputTimeoutOutcome.coder.json(value)
                case .functionShellCallOutputExitOutcome(let value): try Microsoft.Azure.OpenAI.FunctionShellCallOutputExitOutcome.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
