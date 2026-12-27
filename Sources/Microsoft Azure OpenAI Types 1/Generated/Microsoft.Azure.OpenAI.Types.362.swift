public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchCreateFileOperationParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ApplyPatchCreateFileOperationParam.TypeValue
        public var path: String
        public var diff: String

        public init(path: String, diff: String) {
            self.path = path
            self.diff = diff
            self.type = .createFile
        }

        private init(type: Microsoft.Azure.OpenAI.ApplyPatchCreateFileOperationParam.TypeValue, path: String, diff: String) {
            self.type = type
            self.path = path
            self.diff = diff
        }
    }
}

extension Microsoft.Azure.OpenAI.ApplyPatchCreateFileOperationParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ApplyPatchCreateFileOperationParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createFile = "create_file"
    }
}
