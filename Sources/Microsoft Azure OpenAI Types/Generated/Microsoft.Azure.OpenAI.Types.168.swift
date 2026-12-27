public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateThreadRequestToolResourcesFileSearch: Hashable, Sendable, JSON.Coded {
        public var vectorStoreIds: [String]?
        public var vectorStores: [Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesFileSearchVectorStores]?

        public init(vectorStoreIds: [String]? = nil, vectorStores: [Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesFileSearchVectorStores]? = nil) {
            self.vectorStoreIds = vectorStoreIds
            self.vectorStores = vectorStores
        }
    }
}
