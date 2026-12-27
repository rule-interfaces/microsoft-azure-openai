public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalItem: Hashable, Sendable, JSON.Coded {
        public var role: Microsoft.Azure.OpenAI.EvalItem.Role
        public var content: Microsoft.Azure.OpenAI.EvalItemContent
        public var type: String?

        public init(role: Microsoft.Azure.OpenAI.EvalItem.Role, content: Microsoft.Azure.OpenAI.EvalItemContent, type: String? = nil) {
            self.role = role
            self.content = content
            self.type = type
        }
    }
}

extension Microsoft.Azure.OpenAI.EvalItem.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "assistant": .assistant
            case "system": .system
            case "developer": .developer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .assistant: "assistant"
        case .system: "system"
        case .developer: "developer"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.EvalItem {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case assistant
        case system
        case developer
        case other(String)
    }
}
