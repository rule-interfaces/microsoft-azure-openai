public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadObjectToolResourcesFileSearch: Hashable, Sendable, JSON.Coded {
        public var vectorStoreIds: [String]?

        public init(vectorStoreIds: [String]? = nil) {
            self.vectorStoreIds = vectorStoreIds
        }
    }
}
