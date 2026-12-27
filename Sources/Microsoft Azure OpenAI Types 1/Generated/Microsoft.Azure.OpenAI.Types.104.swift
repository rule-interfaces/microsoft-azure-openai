public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationItemComputerToolCallOutput: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ConversationItemComputerToolCallOutput.TypeValue
        public var id: String
        public var callId: String
        public var output: Microsoft.Azure.OpenAI.ComputerScreenshotImage
        public var acknowledgedSafetyChecks: [Microsoft.Azure.OpenAI.ComputerCallSafetyCheckParam]?
        public var status: Microsoft.Azure.OpenAI.ConversationItemComputerToolCallOutput.Status?

        public init(
            id: String,
            callId: String,
            output: Microsoft.Azure.OpenAI.ComputerScreenshotImage,
            acknowledgedSafetyChecks: [Microsoft.Azure.OpenAI.ComputerCallSafetyCheckParam]? = nil,
            status: Microsoft.Azure.OpenAI.ConversationItemComputerToolCallOutput.Status? = nil
        ) {
            self.id = id
            self.callId = callId
            self.output = output
            self.acknowledgedSafetyChecks = acknowledgedSafetyChecks
            self.status = status
            self.type = .computerCallOutput
        }

        private init(
            type: Microsoft.Azure.OpenAI.ConversationItemComputerToolCallOutput.TypeValue,
            id: String,
            callId: String,
            output: Microsoft.Azure.OpenAI.ComputerScreenshotImage,
            acknowledgedSafetyChecks: [Microsoft.Azure.OpenAI.ComputerCallSafetyCheckParam]?,
            status: Microsoft.Azure.OpenAI.ConversationItemComputerToolCallOutput.Status?
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.output = output
            self.acknowledgedSafetyChecks = acknowledgedSafetyChecks
            self.status = status
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemComputerToolCallOutput.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ConversationItemComputerToolCallOutput.Status {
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

extension Microsoft.Azure.OpenAI.ConversationItemComputerToolCallOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerCallOutput = "computer_call_output"
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemComputerToolCallOutput {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
