public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputItemFunctionShellCallItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public let type: Microsoft.Azure.OpenAI.InputItemFunctionShellCallItemParam.TypeValue
        public var action: Microsoft.Azure.OpenAI.FunctionShellActionParam
        public var id: String?
        public var status: Microsoft.Azure.OpenAI.InputItemFunctionShellCallItemParam.Status?
        public var environment: Microsoft.Azure.OpenAI.FunctionShellCallItemParamEnvironment?

        public init(
            callId: String,
            action: Microsoft.Azure.OpenAI.FunctionShellActionParam,
            id: String? = nil,
            status: Microsoft.Azure.OpenAI.InputItemFunctionShellCallItemParam.Status? = nil,
            environment: Microsoft.Azure.OpenAI.FunctionShellCallItemParamEnvironment? = nil
        ) {
            self.callId = callId
            self.action = action
            self.id = id
            self.status = status
            self.environment = environment
            self.type = .shellCall
        }

        private init(
            callId: String,
            type: Microsoft.Azure.OpenAI.InputItemFunctionShellCallItemParam.TypeValue,
            action: Microsoft.Azure.OpenAI.FunctionShellActionParam,
            id: String?,
            status: Microsoft.Azure.OpenAI.InputItemFunctionShellCallItemParam.Status?,
            environment: Microsoft.Azure.OpenAI.FunctionShellCallItemParamEnvironment?
        ) {
            self.callId = callId
            self.type = type
            self.action = action
            self.id = id
            self.status = status
            self.environment = environment
        }
    }
}

extension Microsoft.Azure.OpenAI.InputItemFunctionShellCallItemParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.InputItemFunctionShellCallItemParam.Status {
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

extension Microsoft.Azure.OpenAI.InputItemFunctionShellCallItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shellCall = "shell_call"
    }
}

extension Microsoft.Azure.OpenAI.InputItemFunctionShellCallItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
