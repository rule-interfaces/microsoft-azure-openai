public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationItemToolSearchOutput: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ConversationItemToolSearchOutput.TypeValue
        public var id: String
        public var execution: Microsoft.Azure.OpenAI.ConversationItemToolSearchOutput.Execution
        public var tools: [Microsoft.Azure.OpenAI.Tool]
        public var status: Microsoft.Azure.OpenAI.ConversationItemToolSearchOutput.Status
        public var callId: String?
        public var createdBy: String?

        public init(
            id: String,
            execution: Microsoft.Azure.OpenAI.ConversationItemToolSearchOutput.Execution,
            tools: [Microsoft.Azure.OpenAI.Tool],
            status: Microsoft.Azure.OpenAI.ConversationItemToolSearchOutput.Status,
            callId: String? = nil,
            createdBy: String? = nil
        ) {
            self.id = id
            self.execution = execution
            self.tools = tools
            self.status = status
            self.callId = callId
            self.createdBy = createdBy
            self.type = .toolSearchOutput
        }

        private init(
            type: Microsoft.Azure.OpenAI.ConversationItemToolSearchOutput.TypeValue,
            id: String,
            execution: Microsoft.Azure.OpenAI.ConversationItemToolSearchOutput.Execution,
            tools: [Microsoft.Azure.OpenAI.Tool],
            status: Microsoft.Azure.OpenAI.ConversationItemToolSearchOutput.Status,
            callId: String?,
            createdBy: String?
        ) {
            self.type = type
            self.id = id
            self.execution = execution
            self.tools = tools
            self.status = status
            self.callId = callId
            self.createdBy = createdBy
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemToolSearchOutput.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ConversationItemToolSearchOutput.Execution {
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

extension Microsoft.Azure.OpenAI.ConversationItemToolSearchOutput.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemToolSearchOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearchOutput = "tool_search_output"
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemToolSearchOutput {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case server
        case client
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemToolSearchOutput {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
