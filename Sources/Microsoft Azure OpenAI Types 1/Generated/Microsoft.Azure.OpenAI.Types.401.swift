public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePath: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.FilePath.TypeValue
        public var fileId: String
        public var index: Int64

        public init(fileId: String, index: Int64) {
            self.fileId = fileId
            self.index = index
            self.type = .filePath
        }

        private init(type: Microsoft.Azure.OpenAI.FilePath.TypeValue, fileId: String, index: Int64) {
            self.type = type
            self.fileId = fileId
            self.index = index
        }
    }
}

extension Microsoft.Azure.OpenAI.FilePath.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.FilePath {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case filePath = "file_path"
    }
}
