public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationItemApplyPatchToolCall: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ConversationItemApplyPatchToolCall.TypeValue
        public var id: String
        public var callId: String
        public var status: Microsoft.Azure.OpenAI.ConversationItemApplyPatchToolCall.Status
        public var operation: Microsoft.Azure.OpenAI.ApplyPatchFileOperation
        public var createdBy: String?

        public init(
            id: String,
            callId: String,
            status: Microsoft.Azure.OpenAI.ConversationItemApplyPatchToolCall.Status,
            operation: Microsoft.Azure.OpenAI.ApplyPatchFileOperation,
            createdBy: String? = nil
        ) {
            self.id = id
            self.callId = callId
            self.status = status
            self.operation = operation
            self.createdBy = createdBy
            self.type = .applyPatchCall
        }

        private init(
            type: Microsoft.Azure.OpenAI.ConversationItemApplyPatchToolCall.TypeValue,
            id: String,
            callId: String,
            status: Microsoft.Azure.OpenAI.ConversationItemApplyPatchToolCall.Status,
            operation: Microsoft.Azure.OpenAI.ApplyPatchFileOperation,
            createdBy: String?
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.status = status
            self.operation = operation
            self.createdBy = createdBy
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemApplyPatchToolCall.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ConversationItemApplyPatchToolCall.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemApplyPatchToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyPatchCall = "apply_patch_call"
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemApplyPatchToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case other(String)
    }
}
