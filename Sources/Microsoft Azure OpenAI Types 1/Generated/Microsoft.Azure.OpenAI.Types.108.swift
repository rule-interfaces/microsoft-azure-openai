public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationItemCodeInterpreterToolCall: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ConversationItemCodeInterpreterToolCall.TypeValue
        public var id: String
        public var status: Microsoft.Azure.OpenAI.ConversationItemCodeInterpreterToolCall.Status
        public var containerId: String
        public var code: String?
        public var outputs: [Microsoft.Azure.OpenAI.ConversationItemCodeInterpreterToolCall.Outputs]?

        public init(
            id: String,
            status: Microsoft.Azure.OpenAI.ConversationItemCodeInterpreterToolCall.Status,
            containerId: String,
            code: String? = nil,
            outputs: [Microsoft.Azure.OpenAI.ConversationItemCodeInterpreterToolCall.Outputs]? = nil
        ) {
            self.id = id
            self.status = status
            self.containerId = containerId
            self.code = code
            self.outputs = outputs
            self.type = .codeInterpreterCall
        }

        private init(
            type: Microsoft.Azure.OpenAI.ConversationItemCodeInterpreterToolCall.TypeValue,
            id: String,
            status: Microsoft.Azure.OpenAI.ConversationItemCodeInterpreterToolCall.Status,
            containerId: String,
            code: String?,
            outputs: [Microsoft.Azure.OpenAI.ConversationItemCodeInterpreterToolCall.Outputs]?
        ) {
            self.type = type
            self.id = id
            self.status = status
            self.containerId = containerId
            self.code = code
            self.outputs = outputs
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemCodeInterpreterToolCall.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ConversationItemCodeInterpreterToolCall.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            case "interpreting": .interpreting
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .interpreting: "interpreting"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemCodeInterpreterToolCall.Outputs {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("logs") { return .codeInterpreterOutputLogs(try Microsoft.Azure.OpenAI.CodeInterpreterOutputLogs.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image") { return .codeInterpreterOutputImage(try Microsoft.Azure.OpenAI.CodeInterpreterOutputImage.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .codeInterpreterOutputLogs(let value): try Microsoft.Azure.OpenAI.CodeInterpreterOutputLogs.coder.json(value)
                case .codeInterpreterOutputImage(let value): try Microsoft.Azure.OpenAI.CodeInterpreterOutputImage.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemCodeInterpreterToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeInterpreterCall = "code_interpreter_call"
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemCodeInterpreterToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case interpreting
        case failed
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemCodeInterpreterToolCall {
    public enum Outputs: Hashable, Sendable, JSON.Coded {
        indirect case codeInterpreterOutputLogs(Microsoft.Azure.OpenAI.CodeInterpreterOutputLogs)
        indirect case codeInterpreterOutputImage(Microsoft.Azure.OpenAI.CodeInterpreterOutputImage)
        case other(JSON)
    }
}
