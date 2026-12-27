public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunObjectIncompleteDetails: Hashable, Sendable, JSON.Coded {
        public var reason: Microsoft.Azure.OpenAI.RunObjectIncompleteDetails.Reason?

        public init(reason: Microsoft.Azure.OpenAI.RunObjectIncompleteDetails.Reason? = nil) {
            self.reason = reason
        }
    }
}

extension Microsoft.Azure.OpenAI.RunObjectIncompleteDetails.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "max_completion_tokens": .maxCompletionTokens
            case "max_prompt_tokens": .maxPromptTokens
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .maxCompletionTokens: "max_completion_tokens"
        case .maxPromptTokens: "max_prompt_tokens"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.RunObjectIncompleteDetails {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case maxCompletionTokens
        case maxPromptTokens
        case other(String)
    }
}
