import Coder_Macros
public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Prompt: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var version: String?
        public var variables: JSON?

        public init(id: String, version: String? = nil, variables: JSON? = nil) {
            self.id = id
            self.version = version
            self.variables = variables
        }
    }
}

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeCreateClientSecretRequestExpiresAfter: Hashable, Sendable, JSON.Coded {
        @Absent(Microsoft.Azure.OpenAI.RealtimeCreateClientSecretRequestExpiresAfter.Anchor.createdAt)
        public let anchor: Microsoft.Azure.OpenAI.RealtimeCreateClientSecretRequestExpiresAfter.Anchor
        public var seconds: Int64?

        public init(seconds: Int64? = nil) {
            self.seconds = seconds
            self.anchor = .createdAt
        }

        private init(anchor: Microsoft.Azure.OpenAI.RealtimeCreateClientSecretRequestExpiresAfter.Anchor, seconds: Int64?) {
            self.anchor = anchor
            self.seconds = seconds
        }
    }
}

extension Microsoft.Azure.OpenAI.RealtimeCreateClientSecretRequestExpiresAfter.Anchor {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.RealtimeCreateClientSecretRequestExpiresAfter {
    public enum Anchor: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createdAt = "created_at"
    }
}
