public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseStreamOptions: Hashable, Sendable, JSON.Coded {
        public var includeObfuscation: Bool?

        public init(includeObfuscation: Bool? = nil) {
            self.includeObfuscation = includeObfuscation
        }
    }
}

extension Microsoft.Azure.OpenAI {
    public enum ConversationParam: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case openAiConversationParam2(Microsoft.Azure.OpenAI.OpenAIConversationParam2)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.ConversationParam {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Microsoft.Azure.OpenAI.has(json, ["id"]) { return .openAiConversationParam2(try Microsoft.Azure.OpenAI.OpenAIConversationParam2.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .openAiConversationParam2(let value): try Microsoft.Azure.OpenAI.OpenAIConversationParam2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
