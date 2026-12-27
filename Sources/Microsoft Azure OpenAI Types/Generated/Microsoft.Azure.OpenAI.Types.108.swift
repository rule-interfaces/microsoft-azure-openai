public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEvalCompletionsRunDataSourceInputMessagesTemplate: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSourceInputMessagesTemplate.TypeValue
        public var template: [Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSourceInputMessagesTemplate.Template]

        public init(template: [Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSourceInputMessagesTemplate.Template]) {
            self.template = template
            self.type = .template
        }

        private init(
            type: Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSourceInputMessagesTemplate.TypeValue,
            template: [Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSourceInputMessagesTemplate.Template]
        ) {
            self.type = type
            self.template = template
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSourceInputMessagesTemplate.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSourceInputMessagesTemplate.Template {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("message") { return .easyInputMessage(try Microsoft.Azure.OpenAI.EasyInputMessage.coder.parse(json: json)) }
                if json.isObject && Microsoft.Azure.OpenAI.has(json, ["role", "content"]) { return .evalItem(try Microsoft.Azure.OpenAI.EvalItem.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .easyInputMessage(let value): try Microsoft.Azure.OpenAI.EasyInputMessage.coder.json(value)
                case .evalItem(let value): try Microsoft.Azure.OpenAI.EvalItem.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSourceInputMessagesTemplate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case template
    }
}

extension Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSourceInputMessagesTemplate {
    public enum Template: Hashable, Sendable, JSON.Coded {
        indirect case easyInputMessage(Microsoft.Azure.OpenAI.EasyInputMessage)
        indirect case evalItem(Microsoft.Azure.OpenAI.EvalItem)
        case other(JSON)
    }
}
