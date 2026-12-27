public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentTextAnnotationsFileCitationObjectFileCitation: Hashable, Sendable, JSON.Coded {
        public var fileId: String

        public init(fileId: String) {
            self.fileId = fileId
        }
    }
}
