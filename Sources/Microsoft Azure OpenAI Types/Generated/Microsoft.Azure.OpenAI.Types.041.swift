public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeCreateClientSecretResponse: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var expiresAt: Int64
        public var session: Microsoft.Azure.OpenAI.RealtimeSessionCreateResponseUnion

        public init(value: String, expiresAt: Int64, session: Microsoft.Azure.OpenAI.RealtimeSessionCreateResponseUnion) {
            self.value = value
            self.expiresAt = expiresAt
            self.session = session
        }
    }
}
