public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolChoiceMCP: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ToolChoiceMCP.TypeValue
        public var serverLabel: String
        public var name: String?

        public init(serverLabel: String, name: String? = nil) {
            self.serverLabel = serverLabel
            self.name = name
            self.type = .mcp
        }

        private init(type: Microsoft.Azure.OpenAI.ToolChoiceMCP.TypeValue, serverLabel: String, name: String?) {
            self.type = type
            self.serverLabel = serverLabel
            self.name = name
        }
    }
}

extension Microsoft.Azure.OpenAI.ToolChoiceMCP.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ToolChoiceMCP {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcp
    }
}
