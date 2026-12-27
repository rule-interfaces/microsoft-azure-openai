public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeMCPProtocolError: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.RealtimeMCPProtocolError.TypeValue
        public var code: Int64
        public var message: String

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
            self.type = .protocolError
        }

        private init(type: Microsoft.Azure.OpenAI.RealtimeMCPProtocolError.TypeValue, code: Int64, message: String) {
            self.type = type
            self.code = code
            self.message = message
        }
    }
}

extension Microsoft.Azure.OpenAI.RealtimeMCPProtocolError.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.RealtimeMCPProtocolError {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protocolError = "protocol_error"
    }
}
