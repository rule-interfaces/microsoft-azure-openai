public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputItemFunctionShellCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public let type: Microsoft.Azure.OpenAI.InputItemFunctionShellCallOutputItemParam.TypeValue
        public var output: [Microsoft.Azure.OpenAI.FunctionShellCallOutputContentParam]
        public var id: String?
        public var status: Microsoft.Azure.OpenAI.InputItemFunctionShellCallOutputItemParam.Status?
        public var maxOutputLength: Int64?

        public init(
            callId: String,
            output: [Microsoft.Azure.OpenAI.FunctionShellCallOutputContentParam],
            id: String? = nil,
            status: Microsoft.Azure.OpenAI.InputItemFunctionShellCallOutputItemParam.Status? = nil,
            maxOutputLength: Int64? = nil
        ) {
            self.callId = callId
            self.output = output
            self.id = id
            self.status = status
            self.maxOutputLength = maxOutputLength
            self.type = .shellCallOutput
        }

        private init(
            callId: String,
            type: Microsoft.Azure.OpenAI.InputItemFunctionShellCallOutputItemParam.TypeValue,
            output: [Microsoft.Azure.OpenAI.FunctionShellCallOutputContentParam],
            id: String?,
            status: Microsoft.Azure.OpenAI.InputItemFunctionShellCallOutputItemParam.Status?,
            maxOutputLength: Int64?
        ) {
            self.callId = callId
            self.type = type
            self.output = output
            self.id = id
            self.status = status
            self.maxOutputLength = maxOutputLength
        }
    }
}

extension Microsoft.Azure.OpenAI.InputItemFunctionShellCallOutputItemParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.InputItemFunctionShellCallOutputItemParam.Status {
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

extension Microsoft.Azure.OpenAI.InputItemFunctionShellCallOutputItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shellCallOutput = "shell_call_output"
    }
}

extension Microsoft.Azure.OpenAI.InputItemFunctionShellCallOutputItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
