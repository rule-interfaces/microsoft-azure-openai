public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageObjectIncompleteDetails: Hashable, Sendable, JSON.Coded {
        public var reason: Microsoft.Azure.OpenAI.MessageObjectIncompleteDetails.Reason

        public init(reason: Microsoft.Azure.OpenAI.MessageObjectIncompleteDetails.Reason) {
            self.reason = reason
        }
    }
}

extension Microsoft.Azure.OpenAI.MessageObjectIncompleteDetails.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "content_filter": .contentFilter
            case "max_tokens": .maxTokens
            case "run_cancelled": .runCancelled
            case "run_expired": .runExpired
            case "run_failed": .runFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contentFilter: "content_filter"
        case .maxTokens: "max_tokens"
        case .runCancelled: "run_cancelled"
        case .runExpired: "run_expired"
        case .runFailed: "run_failed"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.MessageObjectIncompleteDetails {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contentFilter
        case maxTokens
        case runCancelled
        case runExpired
        case runFailed
        case other(String)
    }
}
