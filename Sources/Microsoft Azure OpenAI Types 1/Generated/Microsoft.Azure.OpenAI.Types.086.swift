public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputItemComputerCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public let type: Microsoft.Azure.OpenAI.InputItemComputerCallOutputItemParam.TypeValue
        public var output: Microsoft.Azure.OpenAI.ComputerScreenshotImage
        public var id: String?
        public var acknowledgedSafetyChecks: [Microsoft.Azure.OpenAI.ComputerCallSafetyCheckParam]?
        public var status: Microsoft.Azure.OpenAI.InputItemComputerCallOutputItemParam.Status?

        public init(
            callId: String,
            output: Microsoft.Azure.OpenAI.ComputerScreenshotImage,
            id: String? = nil,
            acknowledgedSafetyChecks: [Microsoft.Azure.OpenAI.ComputerCallSafetyCheckParam]? = nil,
            status: Microsoft.Azure.OpenAI.InputItemComputerCallOutputItemParam.Status? = nil
        ) {
            self.callId = callId
            self.output = output
            self.id = id
            self.acknowledgedSafetyChecks = acknowledgedSafetyChecks
            self.status = status
            self.type = .computerCallOutput
        }

        private init(
            callId: String,
            type: Microsoft.Azure.OpenAI.InputItemComputerCallOutputItemParam.TypeValue,
            output: Microsoft.Azure.OpenAI.ComputerScreenshotImage,
            id: String?,
            acknowledgedSafetyChecks: [Microsoft.Azure.OpenAI.ComputerCallSafetyCheckParam]?,
            status: Microsoft.Azure.OpenAI.InputItemComputerCallOutputItemParam.Status?
        ) {
            self.callId = callId
            self.type = type
            self.output = output
            self.id = id
            self.acknowledgedSafetyChecks = acknowledgedSafetyChecks
            self.status = status
        }
    }
}

extension Microsoft.Azure.OpenAI.InputItemComputerCallOutputItemParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.InputItemComputerCallOutputItemParam.Status {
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

extension Microsoft.Azure.OpenAI.InputItemComputerCallOutputItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerCallOutput = "computer_call_output"
    }
}

extension Microsoft.Azure.OpenAI.InputItemComputerCallOutputItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
