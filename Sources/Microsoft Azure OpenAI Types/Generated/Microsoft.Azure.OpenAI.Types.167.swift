public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageObjectAttachments: Hashable, Sendable, JSON.Coded {
        public var fileId: String?
        public var tools: [Microsoft.Azure.OpenAI.MessageObjectAttachments.Tools]?

        public init(fileId: String? = nil, tools: [Microsoft.Azure.OpenAI.MessageObjectAttachments.Tools]? = nil) {
            self.fileId = fileId
            self.tools = tools
        }
    }
}

extension Microsoft.Azure.OpenAI.MessageObjectAttachments.Tools {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("code_interpreter") { return .assistantToolsCode(try Microsoft.Azure.OpenAI.AssistantToolsCode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_search") {
                    return .assistantToolsFileSearchTypeOnly(try Microsoft.Azure.OpenAI.AssistantToolsFileSearchTypeOnly.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .assistantToolsCode(let value): try Microsoft.Azure.OpenAI.AssistantToolsCode.coder.json(value)
                case .assistantToolsFileSearchTypeOnly(let value): try Microsoft.Azure.OpenAI.AssistantToolsFileSearchTypeOnly.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.MessageObjectAttachments {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case assistantToolsCode(Microsoft.Azure.OpenAI.AssistantToolsCode)
        indirect case assistantToolsFileSearchTypeOnly(Microsoft.Azure.OpenAI.AssistantToolsFileSearchTypeOnly)
        case other(JSON)
    }
}
