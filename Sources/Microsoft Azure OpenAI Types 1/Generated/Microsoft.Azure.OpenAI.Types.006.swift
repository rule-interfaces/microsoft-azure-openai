public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserSecurityContext: Hashable, Sendable, JSON.Coded {
        public var applicationName: String?
        public var endUserId: String?
        public var endUserTenantId: String?
        public var sourceIp: String?

        public init(applicationName: String? = nil, endUserId: String? = nil, endUserTenantId: String? = nil, sourceIp: String? = nil) {
            self.applicationName = applicationName
            self.endUserId = endUserId
            self.endUserTenantId = endUserTenantId
            self.sourceIp = sourceIp
        }
    }
}
