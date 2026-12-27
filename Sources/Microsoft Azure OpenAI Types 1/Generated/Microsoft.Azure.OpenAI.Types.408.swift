public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestMessageContentPartFileFile: Hashable, Sendable, JSON.Coded {
        public var filename: String?
        public var fileData: String?
        public var fileId: String?

        public init(filename: String? = nil, fileData: String? = nil, fileId: String? = nil) {
            self.filename = filename
            self.fileData = fileData
            self.fileId = fileId
        }
    }
}
