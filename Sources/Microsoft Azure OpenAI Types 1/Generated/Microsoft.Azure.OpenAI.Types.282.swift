public import JSON

extension Microsoft.Azure.OpenAI {
    public enum ApplyPatchFileOperation: Hashable, Sendable, JSON.Coded {
        indirect case applyPatchCreateFileOperation(Microsoft.Azure.OpenAI.ApplyPatchCreateFileOperation)
        indirect case applyPatchDeleteFileOperation(Microsoft.Azure.OpenAI.ApplyPatchDeleteFileOperation)
        indirect case applyPatchUpdateFileOperation(Microsoft.Azure.OpenAI.ApplyPatchUpdateFileOperation)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.ApplyPatchFileOperation {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("create_file") { return .applyPatchCreateFileOperation(try Microsoft.Azure.OpenAI.ApplyPatchCreateFileOperation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("update_file") { return .applyPatchUpdateFileOperation(try Microsoft.Azure.OpenAI.ApplyPatchUpdateFileOperation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("delete_file") { return .applyPatchDeleteFileOperation(try Microsoft.Azure.OpenAI.ApplyPatchDeleteFileOperation.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .applyPatchCreateFileOperation(let value): try Microsoft.Azure.OpenAI.ApplyPatchCreateFileOperation.coder.json(value)
                case .applyPatchDeleteFileOperation(let value): try Microsoft.Azure.OpenAI.ApplyPatchDeleteFileOperation.coder.json(value)
                case .applyPatchUpdateFileOperation(let value): try Microsoft.Azure.OpenAI.ApplyPatchUpdateFileOperation.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
