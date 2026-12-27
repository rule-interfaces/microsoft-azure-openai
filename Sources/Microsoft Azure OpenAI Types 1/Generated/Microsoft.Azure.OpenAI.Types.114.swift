public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationItemCustomToolCallResource: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ConversationItemCustomToolCallResource.TypeValue
        public var callId: String
        public var name: String
        public var input: String
        public var status: Microsoft.Azure.OpenAI.ConversationItemCustomToolCallResource.Status
        public var id: String?
        public var namespace: String?
        public var createdBy: String?

        public init(
            callId: String,
            name: String,
            input: String,
            status: Microsoft.Azure.OpenAI.ConversationItemCustomToolCallResource.Status,
            id: String? = nil,
            namespace: String? = nil,
            createdBy: String? = nil
        ) {
            self.callId = callId
            self.name = name
            self.input = input
            self.status = status
            self.id = id
            self.namespace = namespace
            self.createdBy = createdBy
            self.type = .customToolCall
        }

        private init(
            type: Microsoft.Azure.OpenAI.ConversationItemCustomToolCallResource.TypeValue,
            callId: String,
            name: String,
            input: String,
            status: Microsoft.Azure.OpenAI.ConversationItemCustomToolCallResource.Status,
            id: String?,
            namespace: String?,
            createdBy: String?
        ) {
            self.type = type
            self.callId = callId
            self.name = name
            self.input = input
            self.status = status
            self.id = id
            self.namespace = namespace
            self.createdBy = createdBy
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemCustomToolCallResource.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ConversationItemCustomToolCallResource.Status {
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

extension Microsoft.Azure.OpenAI.ConversationItemCustomToolCallResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customToolCall = "custom_tool_call"
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemCustomToolCallResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
