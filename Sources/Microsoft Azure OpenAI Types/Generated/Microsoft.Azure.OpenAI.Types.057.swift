public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum AssistantTool: Hashable, Sendable, JSON.Coded {
        indirect case assistantToolsCode(Microsoft.Azure.OpenAI.AssistantToolsCode)
        indirect case assistantToolsFileSearch(Microsoft.Azure.OpenAI.AssistantToolsFileSearch)
        indirect case assistantToolsFunction(Microsoft.Azure.OpenAI.AssistantToolsFunction)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.AssistantTool {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("function") { return .assistantToolsFunction(try Microsoft.Azure.OpenAI.AssistantToolsFunction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code_interpreter") { return .assistantToolsCode(try Microsoft.Azure.OpenAI.AssistantToolsCode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_search") { return .assistantToolsFileSearch(try Microsoft.Azure.OpenAI.AssistantToolsFileSearch.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .assistantToolsCode(let value): try Microsoft.Azure.OpenAI.AssistantToolsCode.coder.json(value)
                case .assistantToolsFileSearch(let value): try Microsoft.Azure.OpenAI.AssistantToolsFileSearch.coder.json(value)
                case .assistantToolsFunction(let value): try Microsoft.Azure.OpenAI.AssistantToolsFunction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
