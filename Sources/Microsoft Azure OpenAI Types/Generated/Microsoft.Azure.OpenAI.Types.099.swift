public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationItemWebSearchToolCall: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Microsoft.Azure.OpenAI.ConversationItemWebSearchToolCall.TypeValue
        public var status: Microsoft.Azure.OpenAI.ConversationItemWebSearchToolCall.Status
        public var action: Microsoft.Azure.OpenAI.ConversationItemWebSearchToolCall.Action

        public init(id: String, status: Microsoft.Azure.OpenAI.ConversationItemWebSearchToolCall.Status, action: Microsoft.Azure.OpenAI.ConversationItemWebSearchToolCall.Action) {
            self.id = id
            self.status = status
            self.action = action
            self.type = .webSearchCall
        }

        private init(
            id: String,
            type: Microsoft.Azure.OpenAI.ConversationItemWebSearchToolCall.TypeValue,
            status: Microsoft.Azure.OpenAI.ConversationItemWebSearchToolCall.Status,
            action: Microsoft.Azure.OpenAI.ConversationItemWebSearchToolCall.Action
        ) {
            self.id = id
            self.type = type
            self.status = status
            self.action = action
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemWebSearchToolCall.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ConversationItemWebSearchToolCall.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "searching": .searching
            case "completed": .completed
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
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemWebSearchToolCall.Action {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("find_in_page") { return .webSearchActionFind(try Microsoft.Azure.OpenAI.WebSearchActionFind.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("search") { return .webSearchActionSearch(try Microsoft.Azure.OpenAI.WebSearchActionSearch.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("open_page") { return .webSearchActionOpenPage(try Microsoft.Azure.OpenAI.WebSearchActionOpenPage.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .webSearchActionSearch(let value): try Microsoft.Azure.OpenAI.WebSearchActionSearch.coder.json(value)
                case .webSearchActionOpenPage(let value): try Microsoft.Azure.OpenAI.WebSearchActionOpenPage.coder.json(value)
                case .webSearchActionFind(let value): try Microsoft.Azure.OpenAI.WebSearchActionFind.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemWebSearchToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearchCall = "web_search_call"
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemWebSearchToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case searching
        case completed
        case failed
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemWebSearchToolCall {
    public enum Action: Hashable, Sendable, JSON.Coded {
        indirect case webSearchActionSearch(Microsoft.Azure.OpenAI.WebSearchActionSearch)
        indirect case webSearchActionOpenPage(Microsoft.Azure.OpenAI.WebSearchActionOpenPage)
        indirect case webSearchActionFind(Microsoft.Azure.OpenAI.WebSearchActionFind)
        case other(JSON)
    }
}
