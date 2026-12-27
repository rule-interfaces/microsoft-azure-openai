public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum RunStepDetailsToolCall: Hashable, Sendable, JSON.Coded {
        indirect case runStepDetailsToolCallsCodeObject(Microsoft.Azure.OpenAI.RunStepDetailsToolCallsCodeObject)
        indirect case runStepDetailsToolCallsFileSearchObject(Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFileSearchObject)
        indirect case runStepDetailsToolCallsFunctionObject(Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFunctionObject)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.RunStepDetailsToolCall {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("code_interpreter") {
                    return .runStepDetailsToolCallsCodeObject(try Microsoft.Azure.OpenAI.RunStepDetailsToolCallsCodeObject.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("file_search") {
                    return .runStepDetailsToolCallsFileSearchObject(try Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFileSearchObject.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("function") {
                    return .runStepDetailsToolCallsFunctionObject(try Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFunctionObject.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .runStepDetailsToolCallsCodeObject(let value): try Microsoft.Azure.OpenAI.RunStepDetailsToolCallsCodeObject.coder.json(value)
                case .runStepDetailsToolCallsFileSearchObject(let value): try Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFileSearchObject.coder.json(value)
                case .runStepDetailsToolCallsFunctionObject(let value): try Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFunctionObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
