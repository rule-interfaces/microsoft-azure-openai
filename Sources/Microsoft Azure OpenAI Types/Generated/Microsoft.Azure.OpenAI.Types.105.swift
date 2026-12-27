public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationItemMcpListTools: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ConversationItemMcpListTools.TypeValue
        public var id: String
        public var serverLabel: String
        public var tools: [Microsoft.Azure.OpenAI.MCPListToolsTool]
        public var error: Microsoft.Azure.OpenAI.RealtimeMCPError?

        public init(id: String, serverLabel: String, tools: [Microsoft.Azure.OpenAI.MCPListToolsTool], error: Microsoft.Azure.OpenAI.RealtimeMCPError? = nil) {
            self.id = id
            self.serverLabel = serverLabel
            self.tools = tools
            self.error = error
            self.type = .mcpListTools
        }

        private init(
            type: Microsoft.Azure.OpenAI.ConversationItemMcpListTools.TypeValue,
            id: String,
            serverLabel: String,
            tools: [Microsoft.Azure.OpenAI.MCPListToolsTool],
            error: Microsoft.Azure.OpenAI.RealtimeMCPError?
        ) {
            self.type = type
            self.id = id
            self.serverLabel = serverLabel
            self.tools = tools
            self.error = error
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemMcpListTools.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ConversationItemMcpListTools {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpListTools = "mcp_list_tools"
    }
}
