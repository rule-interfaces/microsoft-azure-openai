public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPToolFilter: Hashable, Sendable, JSON.Coded {
        public var toolNames: [String]?
        public var readOnly: Bool?

        public init(toolNames: [String]? = nil, readOnly: Bool? = nil) {
            self.toolNames = toolNames
            self.readOnly = readOnly
        }
    }
}

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPToolRequireApproval: Hashable, Sendable, JSON.Coded {
        public var always: Microsoft.Azure.OpenAI.MCPToolFilter?
        public var never: Microsoft.Azure.OpenAI.MCPToolFilter?

        public init(always: Microsoft.Azure.OpenAI.MCPToolFilter? = nil, never: Microsoft.Azure.OpenAI.MCPToolFilter? = nil) {
            self.always = always
            self.never = never
        }
    }
}
