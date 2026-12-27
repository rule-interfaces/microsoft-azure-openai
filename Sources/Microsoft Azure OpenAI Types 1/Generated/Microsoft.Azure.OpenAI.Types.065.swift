public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorDetail: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: String?
        public var param: String?
        public var type: String?
        public var innerError: JSON?

        public init(message: String, code: String? = nil, param: String? = nil, type: String? = nil, innerError: JSON? = nil) {
            self.message = message
            self.code = code
            self.param = param
            self.type = type
            self.innerError = innerError
        }
    }
}

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchError: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var message: String?
        public var param: String?
        public var line: Int64?

        public init(code: String? = nil, message: String? = nil, param: String? = nil, line: Int64? = nil) {
            self.code = code
            self.message = message
            self.param = param
            self.line = line
        }
    }
}
