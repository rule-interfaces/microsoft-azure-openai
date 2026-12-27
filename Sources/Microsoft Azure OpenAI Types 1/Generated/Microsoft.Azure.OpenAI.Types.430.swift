public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentTextAnnotationsFileCitationObject: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.MessageContentTextAnnotationsFileCitationObject.TypeValue
        public var text: String
        public var fileCitation: Microsoft.Azure.OpenAI.MessageContentTextAnnotationsFileCitationObjectFileCitation
        public var startIndex: Int64
        public var endIndex: Int64

        public init(text: String, fileCitation: Microsoft.Azure.OpenAI.MessageContentTextAnnotationsFileCitationObjectFileCitation, startIndex: Int64, endIndex: Int64) {
            self.text = text
            self.fileCitation = fileCitation
            self.startIndex = startIndex
            self.endIndex = endIndex
            self.type = .fileCitation
        }

        private init(
            type: Microsoft.Azure.OpenAI.MessageContentTextAnnotationsFileCitationObject.TypeValue,
            text: String,
            fileCitation: Microsoft.Azure.OpenAI.MessageContentTextAnnotationsFileCitationObjectFileCitation,
            startIndex: Int64,
            endIndex: Int64
        ) {
            self.type = type
            self.text = text
            self.fileCitation = fileCitation
            self.startIndex = startIndex
            self.endIndex = endIndex
        }
    }
}

extension Microsoft.Azure.OpenAI.MessageContentTextAnnotationsFileCitationObject.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.MessageContentTextAnnotationsFileCitationObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileCitation = "file_citation"
    }
}
