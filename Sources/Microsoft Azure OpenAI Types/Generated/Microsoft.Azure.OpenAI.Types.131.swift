public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputItemFileSearchToolCall: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Microsoft.Azure.OpenAI.OutputItemFileSearchToolCall.TypeValue
        public var status: Microsoft.Azure.OpenAI.OutputItemFileSearchToolCall.Status
        public var queries: [String]
        public var results: [Microsoft.Azure.OpenAI.FileSearchToolCallResults]?

        public init(id: String, status: Microsoft.Azure.OpenAI.OutputItemFileSearchToolCall.Status, queries: [String], results: [Microsoft.Azure.OpenAI.FileSearchToolCallResults]? = nil) {
            self.id = id
            self.status = status
            self.queries = queries
            self.results = results
            self.type = .fileSearchCall
        }

        private init(
            id: String,
            type: Microsoft.Azure.OpenAI.OutputItemFileSearchToolCall.TypeValue,
            status: Microsoft.Azure.OpenAI.OutputItemFileSearchToolCall.Status,
            queries: [String],
            results: [Microsoft.Azure.OpenAI.FileSearchToolCallResults]?
        ) {
            self.id = id
            self.type = type
            self.status = status
            self.queries = queries
            self.results = results
        }
    }
}

extension Microsoft.Azure.OpenAI.OutputItemFileSearchToolCall.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.OutputItemFileSearchToolCall.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "searching": .searching
            case "completed": .completed
            case "incomplete": .incomplete
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .searching: "searching"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.OutputItemFileSearchToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileSearchCall = "file_search_call"
    }
}

extension Microsoft.Azure.OpenAI.OutputItemFileSearchToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case searching
        case completed
        case incomplete
        case failed
        case other(String)
    }
}
