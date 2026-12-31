public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GraderEndpoint: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.GraderEndpoint.TypeValue
        public var name: String
        public var url: String
        public var headers: JSON?
        public var rateLimit: Int32?
        public var passThreshold: JSON.Decimal?

        public init(name: String, url: String, headers: JSON? = nil, rateLimit: Int32? = nil, passThreshold: JSON.Decimal? = nil) {
            self.name = name
            self.url = url
            self.headers = headers
            self.rateLimit = rateLimit
            self.passThreshold = passThreshold
            self.type = .endpoint
        }

        private init(type: Microsoft.Azure.OpenAI.GraderEndpoint.TypeValue, name: String, url: String, headers: JSON?, rateLimit: Int32?, passThreshold: JSON.Decimal?) {
            self.type = type
            self.name = name
            self.url = url
            self.headers = headers
            self.rateLimit = rateLimit
            self.passThreshold = passThreshold
        }
    }
}

extension Microsoft.Azure.OpenAI.GraderEndpoint.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.GraderEndpoint {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case endpoint
    }
}
