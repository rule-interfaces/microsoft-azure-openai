public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStoreExpirationAfter: Hashable, Sendable, JSON.Coded {
        public let anchor: Microsoft.Azure.OpenAI.VectorStoreExpirationAfter.Anchor
        public var days: Int64

        public init(days: Int64) {
            self.days = days
            self.anchor = .lastActiveAt
        }

        private init(anchor: Microsoft.Azure.OpenAI.VectorStoreExpirationAfter.Anchor, days: Int64) {
            self.anchor = anchor
            self.days = days
        }
    }
}

extension Microsoft.Azure.OpenAI.VectorStoreExpirationAfter.Anchor {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.VectorStoreExpirationAfter {
    public enum Anchor: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lastActiveAt = "last_active_at"
    }
}
