public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepObjectLastError: Hashable, Sendable, JSON.Coded {
        public var code: Microsoft.Azure.OpenAI.RunStepObjectLastError.Code
        public var message: String

        public init(code: Microsoft.Azure.OpenAI.RunStepObjectLastError.Code, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Microsoft.Azure.OpenAI.RunStepObjectLastError.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "server_error": .serverError
            case "rate_limit_exceeded": .rateLimitExceeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serverError: "server_error"
        case .rateLimitExceeded: "rate_limit_exceeded"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.RunStepObjectLastError {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serverError
        case rateLimitExceeded
        case other(String)
    }
}
