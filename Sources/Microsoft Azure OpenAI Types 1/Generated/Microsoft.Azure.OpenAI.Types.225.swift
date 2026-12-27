public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunObjectLastError: Hashable, Sendable, JSON.Coded {
        public var code: Microsoft.Azure.OpenAI.RunObjectLastError.Code
        public var message: String

        public init(code: Microsoft.Azure.OpenAI.RunObjectLastError.Code, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Microsoft.Azure.OpenAI.RunObjectLastError.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "server_error": .serverError
            case "rate_limit_exceeded": .rateLimitExceeded
            case "invalid_prompt": .invalidPrompt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serverError: "server_error"
        case .rateLimitExceeded: "rate_limit_exceeded"
        case .invalidPrompt: "invalid_prompt"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.RunObjectLastError {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serverError
        case rateLimitExceeded
        case invalidPrompt
        case other(String)
    }
}
