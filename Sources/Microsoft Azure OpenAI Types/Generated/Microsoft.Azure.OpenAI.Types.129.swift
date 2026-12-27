public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NamespaceToolParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.NamespaceToolParam.TypeValue
        public var name: String
        public var description: String
        public var tools: [Microsoft.Azure.OpenAI.NamespaceToolParam.Tools]

        public init(name: String, description: String, tools: [Microsoft.Azure.OpenAI.NamespaceToolParam.Tools]) {
            self.name = name
            self.description = description
            self.tools = tools
            self.type = .namespace
        }

        private init(type: Microsoft.Azure.OpenAI.NamespaceToolParam.TypeValue, name: String, description: String, tools: [Microsoft.Azure.OpenAI.NamespaceToolParam.Tools]) {
            self.type = type
            self.name = name
            self.description = description
            self.tools = tools
        }
    }
}

extension Microsoft.Azure.OpenAI.NamespaceToolParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.NamespaceToolParam.Tools {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("function") { return .functionToolParam(try Microsoft.Azure.OpenAI.FunctionToolParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom") { return .customToolParam(try Microsoft.Azure.OpenAI.CustomToolParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .functionToolParam(let value): try Microsoft.Azure.OpenAI.FunctionToolParam.coder.json(value)
                case .customToolParam(let value): try Microsoft.Azure.OpenAI.CustomToolParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.NamespaceToolParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case namespace
    }
}

extension Microsoft.Azure.OpenAI.NamespaceToolParam {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case functionToolParam(Microsoft.Azure.OpenAI.FunctionToolParam)
        indirect case customToolParam(Microsoft.Azure.OpenAI.CustomToolParam)
        case other(JSON)
    }
}
