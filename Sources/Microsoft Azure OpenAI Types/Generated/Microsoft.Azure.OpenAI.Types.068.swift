public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListVectorStoreFilesResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [Microsoft.Azure.OpenAI.VectorStoreFileObject]
        public var firstId: String
        public var lastId: String
        public var hasMore: Bool

        public init(object: String, data: [Microsoft.Azure.OpenAI.VectorStoreFileObject], firstId: String, lastId: String, hasMore: Bool) {
            self.object = object
            self.data = data
            self.firstId = firstId
            self.lastId = lastId
            self.hasMore = hasMore
        }
    }
}
