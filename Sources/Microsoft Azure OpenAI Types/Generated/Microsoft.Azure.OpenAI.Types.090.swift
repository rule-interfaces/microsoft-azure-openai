public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputItemToolSearchOutputItemParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.InputItemToolSearchOutputItemParam.TypeValue
        public var tools: [Microsoft.Azure.OpenAI.Tool]
        public var id: String?
        public var callId: String?
        public var execution: Microsoft.Azure.OpenAI.InputItemToolSearchOutputItemParam.Execution?
        public var status: Microsoft.Azure.OpenAI.InputItemToolSearchOutputItemParam.Status?

        public init(
            tools: [Microsoft.Azure.OpenAI.Tool],
            id: String? = nil,
            callId: String? = nil,
            execution: Microsoft.Azure.OpenAI.InputItemToolSearchOutputItemParam.Execution? = nil,
            status: Microsoft.Azure.OpenAI.InputItemToolSearchOutputItemParam.Status? = nil
        ) {
            self.tools = tools
            self.id = id
            self.callId = callId
            self.execution = execution
            self.status = status
            self.type = .toolSearchOutput
        }

        private init(
            type: Microsoft.Azure.OpenAI.InputItemToolSearchOutputItemParam.TypeValue,
            tools: [Microsoft.Azure.OpenAI.Tool],
            id: String?,
            callId: String?,
            execution: Microsoft.Azure.OpenAI.InputItemToolSearchOutputItemParam.Execution?,
            status: Microsoft.Azure.OpenAI.InputItemToolSearchOutputItemParam.Status?
        ) {
            self.type = type
            self.tools = tools
            self.id = id
            self.callId = callId
            self.execution = execution
            self.status = status
        }
    }
}

extension Microsoft.Azure.OpenAI.InputItemToolSearchOutputItemParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.InputItemToolSearchOutputItemParam.Execution {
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

extension Microsoft.Azure.OpenAI.InputItemToolSearchOutputItemParam.Status {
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

extension Microsoft.Azure.OpenAI.InputItemToolSearchOutputItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearchOutput = "tool_search_output"
    }
}

extension Microsoft.Azure.OpenAI.InputItemToolSearchOutputItemParam {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case server
        case client
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.InputItemToolSearchOutputItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
