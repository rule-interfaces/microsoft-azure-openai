public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseIncompleteDetails: Hashable, Sendable, JSON.Coded {
        public var reason: Microsoft.Azure.OpenAI.ResponseIncompleteDetails.Reason?

        public init(reason: Microsoft.Azure.OpenAI.ResponseIncompleteDetails.Reason? = nil) {
            self.reason = reason
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseIncompleteDetails.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "max_output_tokens": .maxOutputTokens
            case "content_filter": .contentFilter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .maxOutputTokens: "max_output_tokens"
        case .contentFilter: "content_filter"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseIncompleteDetails {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case maxOutputTokens
        case contentFilter
        case other(String)
    }
}
