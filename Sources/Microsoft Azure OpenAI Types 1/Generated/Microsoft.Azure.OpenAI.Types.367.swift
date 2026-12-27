public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeMCPHTTPError: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.RealtimeMCPHTTPError.TypeValue
        public var code: Int64
        public var message: String

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
            self.type = .httpError
        }

        private init(type: Microsoft.Azure.OpenAI.RealtimeMCPHTTPError.TypeValue, code: Int64, message: String) {
            self.type = type
            self.code = code
            self.message = message
        }
    }
}

extension Microsoft.Azure.OpenAI.RealtimeMCPHTTPError.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.RealtimeMCPHTTPError {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpError = "http_error"
    }
}
