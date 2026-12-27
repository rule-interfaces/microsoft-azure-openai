public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeSessionCreateRequestTurnDetection: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var threshold: Double?
        public var prefixPaddingMs: Int64?
        public var silenceDurationMs: Int64?

        public init(type: String? = nil, threshold: Double? = nil, prefixPaddingMs: Int64? = nil, silenceDurationMs: Int64? = nil) {
            self.type = type
            self.threshold = threshold
            self.prefixPaddingMs = prefixPaddingMs
            self.silenceDurationMs = silenceDurationMs
        }
    }
}

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeSessionCreateRequestTools: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var name: String?
        public var description: String?
        public var parameters: JSON?

        public init(type: String? = nil, name: String? = nil, description: String? = nil, parameters: JSON? = nil) {
            self.type = type
            self.name = name
            self.description = description
            self.parameters = parameters
        }
    }
}
