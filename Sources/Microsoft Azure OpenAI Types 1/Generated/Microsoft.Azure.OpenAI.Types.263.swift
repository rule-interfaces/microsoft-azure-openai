public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileSearchToolCallResults: Hashable, Sendable, JSON.Coded {
        public var fileId: String?
        public var text: String?
        public var filename: String?
        public var attributes: JSON?
        public var score: Double?

        public init(fileId: String? = nil, text: String? = nil, filename: String? = nil, attributes: JSON? = nil, score: Double? = nil) {
            self.fileId = fileId
            self.text = text
            self.filename = filename
            self.attributes = attributes
            self.score = score
        }
    }
}
