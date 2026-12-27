public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchDeleteFileOperation: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ApplyPatchDeleteFileOperation.TypeValue
        public var path: String

        public init(path: String) {
            self.path = path
            self.type = .deleteFile
        }

        private init(type: Microsoft.Azure.OpenAI.ApplyPatchDeleteFileOperation.TypeValue, path: String) {
            self.type = type
            self.path = path
        }
    }
}

extension Microsoft.Azure.OpenAI.ApplyPatchDeleteFileOperation.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ApplyPatchDeleteFileOperation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleteFile = "delete_file"
    }
}
