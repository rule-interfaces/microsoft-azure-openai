public import JSON

extension Microsoft.Azure.OpenAI {
    public enum ApplyPatchOperationParam: Hashable, Sendable, JSON.Coded {
        indirect case applyPatchCreateFileOperationParam(Microsoft.Azure.OpenAI.ApplyPatchCreateFileOperationParam)
        indirect case applyPatchDeleteFileOperationParam(Microsoft.Azure.OpenAI.ApplyPatchDeleteFileOperationParam)
        indirect case applyPatchUpdateFileOperationParam(Microsoft.Azure.OpenAI.ApplyPatchUpdateFileOperationParam)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.ApplyPatchOperationParam {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("create_file") {
                    return .applyPatchCreateFileOperationParam(try Microsoft.Azure.OpenAI.ApplyPatchCreateFileOperationParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("update_file") {
                    return .applyPatchUpdateFileOperationParam(try Microsoft.Azure.OpenAI.ApplyPatchUpdateFileOperationParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("delete_file") {
                    return .applyPatchDeleteFileOperationParam(try Microsoft.Azure.OpenAI.ApplyPatchDeleteFileOperationParam.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .applyPatchCreateFileOperationParam(let value): try Microsoft.Azure.OpenAI.ApplyPatchCreateFileOperationParam.coder.json(value)
                case .applyPatchDeleteFileOperationParam(let value): try Microsoft.Azure.OpenAI.ApplyPatchDeleteFileOperationParam.coder.json(value)
                case .applyPatchUpdateFileOperationParam(let value): try Microsoft.Azure.OpenAI.ApplyPatchUpdateFileOperationParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
