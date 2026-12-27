public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsToolCallsFileSearchResultObject: Hashable, Sendable, JSON.Coded {
        public var fileId: String
        public var fileName: String
        public var score: Double
        public var content: [Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFileSearchResultObjectContent]?

        public init(fileId: String, fileName: String, score: Double, content: [Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFileSearchResultObjectContent]? = nil) {
            self.fileId = fileId
            self.fileName = fileName
            self.score = score
            self.content = content
        }
    }
}
