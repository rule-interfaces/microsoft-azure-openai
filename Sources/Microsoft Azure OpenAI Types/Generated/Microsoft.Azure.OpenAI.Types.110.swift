public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEvalResponsesRunDataSourceInputMessagesTemplate: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSourceInputMessagesTemplate.TypeValue
        public var template: [Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSourceInputMessagesTemplate.Template]

        public init(template: [Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSourceInputMessagesTemplate.Template]) {
            self.template = template
            self.type = .template
        }

        private init(
            type: Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSourceInputMessagesTemplate.TypeValue,
            template: [Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSourceInputMessagesTemplate.Template]
        ) {
            self.type = type
            self.template = template
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSourceInputMessagesTemplate.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSourceInputMessagesTemplate.Template {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Microsoft.Azure.OpenAI.has(json, ["role", "content"]) {
                    do throws(JSON.Error) {
                        return .object(try Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSourceInputMessagesTemplate.Template.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Microsoft.Azure.OpenAI.has(json, ["role", "content"]) { return .evalItem(try Microsoft.Azure.OpenAI.EvalItem.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSourceInputMessagesTemplate.Template.Object.coder.json(value)
                case .evalItem(let value): try Microsoft.Azure.OpenAI.EvalItem.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSourceInputMessagesTemplate.Template {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: String

        public init(role: String, content: String) {
            self.role = role
            self.content = content
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSourceInputMessagesTemplate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case template
    }
}

extension Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSourceInputMessagesTemplate {
    public enum Template: Hashable, Sendable, JSON.Coded {
        indirect case object(Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSourceInputMessagesTemplate.Template.Object)
        indirect case evalItem(Microsoft.Azure.OpenAI.EvalItem)
        case other(JSON)
    }
}
