public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputItemToolSearchCallItemParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.InputItemToolSearchCallItemParam.TypeValue
        public var arguments: JSON
        public var id: String?
        public var callId: String?
        public var execution: Microsoft.Azure.OpenAI.InputItemToolSearchCallItemParam.Execution?
        public var status: Microsoft.Azure.OpenAI.InputItemToolSearchCallItemParam.Status?

        public init(
            arguments: JSON,
            id: String? = nil,
            callId: String? = nil,
            execution: Microsoft.Azure.OpenAI.InputItemToolSearchCallItemParam.Execution? = nil,
            status: Microsoft.Azure.OpenAI.InputItemToolSearchCallItemParam.Status? = nil
        ) {
            self.arguments = arguments
            self.id = id
            self.callId = callId
            self.execution = execution
            self.status = status
            self.type = .toolSearchCall
        }

        private init(
            type: Microsoft.Azure.OpenAI.InputItemToolSearchCallItemParam.TypeValue,
            arguments: JSON,
            id: String?,
            callId: String?,
            execution: Microsoft.Azure.OpenAI.InputItemToolSearchCallItemParam.Execution?,
            status: Microsoft.Azure.OpenAI.InputItemToolSearchCallItemParam.Status?
        ) {
            self.type = type
            self.arguments = arguments
            self.id = id
            self.callId = callId
            self.execution = execution
            self.status = status
        }
    }
}

extension Microsoft.Azure.OpenAI.InputItemToolSearchCallItemParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.InputItemToolSearchCallItemParam.Execution {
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

extension Microsoft.Azure.OpenAI.InputItemToolSearchCallItemParam.Status {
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

extension Microsoft.Azure.OpenAI.InputItemToolSearchCallItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearchCall = "tool_search_call"
    }
}

extension Microsoft.Azure.OpenAI.InputItemToolSearchCallItemParam {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case server
        case client
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.InputItemToolSearchCallItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
