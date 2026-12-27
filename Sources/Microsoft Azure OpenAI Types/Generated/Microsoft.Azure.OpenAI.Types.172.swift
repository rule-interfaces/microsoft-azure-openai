public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum ChunkingStrategyResponse: Hashable, Sendable, JSON.Coded {
        indirect case staticChunkingStrategyResponseParam(Microsoft.Azure.OpenAI.StaticChunkingStrategyResponseParam)
        indirect case otherChunkingStrategyResponseParam(Microsoft.Azure.OpenAI.OtherChunkingStrategyResponseParam)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.ChunkingStrategyResponse {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("static") {
                    return .staticChunkingStrategyResponseParam(try Microsoft.Azure.OpenAI.StaticChunkingStrategyResponseParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("other") {
                    return .otherChunkingStrategyResponseParam(try Microsoft.Azure.OpenAI.OtherChunkingStrategyResponseParam.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .staticChunkingStrategyResponseParam(let value): try Microsoft.Azure.OpenAI.StaticChunkingStrategyResponseParam.coder.json(value)
                case .otherChunkingStrategyResponseParam(let value): try Microsoft.Azure.OpenAI.OtherChunkingStrategyResponseParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
