public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentTextAnnotationsFilePathObject: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.MessageContentTextAnnotationsFilePathObject.TypeValue
        public var text: String
        public var filePath: Microsoft.Azure.OpenAI.MessageContentTextAnnotationsFilePathObjectFilePath
        public var startIndex: Int64
        public var endIndex: Int64

        public init(text: String, filePath: Microsoft.Azure.OpenAI.MessageContentTextAnnotationsFilePathObjectFilePath, startIndex: Int64, endIndex: Int64) {
            self.text = text
            self.filePath = filePath
            self.startIndex = startIndex
            self.endIndex = endIndex
            self.type = .filePath
        }

        private init(
            type: Microsoft.Azure.OpenAI.MessageContentTextAnnotationsFilePathObject.TypeValue,
            text: String,
            filePath: Microsoft.Azure.OpenAI.MessageContentTextAnnotationsFilePathObjectFilePath,
            startIndex: Int64,
            endIndex: Int64
        ) {
            self.type = type
            self.text = text
            self.filePath = filePath
            self.startIndex = startIndex
            self.endIndex = endIndex
        }
    }
}

extension Microsoft.Azure.OpenAI.MessageContentTextAnnotationsFilePathObject.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.MessageContentTextAnnotationsFilePathObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case filePath = "file_path"
    }
}
