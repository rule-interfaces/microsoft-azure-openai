public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchUpdateFileOperation: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ApplyPatchUpdateFileOperation.TypeValue
        public var path: String
        public var diff: String

        public init(path: String, diff: String) {
            self.path = path
            self.diff = diff
            self.type = .updateFile
        }

        private init(type: Microsoft.Azure.OpenAI.ApplyPatchUpdateFileOperation.TypeValue, path: String, diff: String) {
            self.type = type
            self.path = path
            self.diff = diff
        }
    }
}

extension Microsoft.Azure.OpenAI.ApplyPatchUpdateFileOperation.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ApplyPatchUpdateFileOperation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateFile = "update_file"
    }
}
