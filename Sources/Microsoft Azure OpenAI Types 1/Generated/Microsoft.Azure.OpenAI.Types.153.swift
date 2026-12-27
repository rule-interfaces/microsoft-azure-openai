public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolSearchToolParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ToolSearchToolParam.TypeValue
        public var execution: Microsoft.Azure.OpenAI.ToolSearchToolParam.Execution?
        public var description: String?
        public var parameters: JSON?

        public init(execution: Microsoft.Azure.OpenAI.ToolSearchToolParam.Execution? = nil, description: String? = nil, parameters: JSON? = nil) {
            self.execution = execution
            self.description = description
            self.parameters = parameters
            self.type = .toolSearch
        }

        private init(type: Microsoft.Azure.OpenAI.ToolSearchToolParam.TypeValue, execution: Microsoft.Azure.OpenAI.ToolSearchToolParam.Execution?, description: String?, parameters: JSON?) {
            self.type = type
            self.execution = execution
            self.description = description
            self.parameters = parameters
        }
    }
}

extension Microsoft.Azure.OpenAI.ToolSearchToolParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ToolSearchToolParam.Execution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "server": .server
            case "client": .client
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .server: "server"
        case .client: "client"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ToolSearchToolParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearch = "tool_search"
    }
}

extension Microsoft.Azure.OpenAI.ToolSearchToolParam {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case server
        case client
        case other(String)
    }
}
