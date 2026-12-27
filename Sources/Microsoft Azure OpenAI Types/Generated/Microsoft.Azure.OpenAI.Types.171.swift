public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStoreSearchResultItem: Hashable, Sendable, JSON.Coded {
        public var fileId: String
        public var filename: String
        public var score: Double
        public var content: [Microsoft.Azure.OpenAI.VectorStoreSearchResultContentObject]
        public var attributes: JSON?

        public init(fileId: String, filename: String, score: Double, content: [Microsoft.Azure.OpenAI.VectorStoreSearchResultContentObject], attributes: JSON? = nil) {
            self.fileId = fileId
            self.filename = filename
            self.score = score
            self.content = content
            self.attributes = attributes
        }
    }
}
