public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateContainerBodyExpiresAfter: Hashable, Sendable, JSON.Coded {
        public let anchor: Microsoft.Azure.OpenAI.CreateContainerBodyExpiresAfter.Anchor
        public var minutes: Int64

        public init(minutes: Int64) {
            self.minutes = minutes
            self.anchor = .lastActiveAt
        }

        private init(anchor: Microsoft.Azure.OpenAI.CreateContainerBodyExpiresAfter.Anchor, minutes: Int64) {
            self.anchor = anchor
            self.minutes = minutes
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateContainerBodyExpiresAfter.Anchor {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.CreateContainerBodyExpiresAfter {
    public enum Anchor: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lastActiveAt = "last_active_at"
    }
}
