public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum ChunkingStrategyRequestParam: Hashable, Sendable, JSON.Coded {
        indirect case autoChunkingStrategyRequestParam(Microsoft.Azure.OpenAI.AutoChunkingStrategyRequestParam)
        indirect case staticChunkingStrategyRequestParam(Microsoft.Azure.OpenAI.StaticChunkingStrategyRequestParam)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.ChunkingStrategyRequestParam {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("static") {
                    return .staticChunkingStrategyRequestParam(try Microsoft.Azure.OpenAI.StaticChunkingStrategyRequestParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("auto") { return .autoChunkingStrategyRequestParam(try Microsoft.Azure.OpenAI.AutoChunkingStrategyRequestParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .autoChunkingStrategyRequestParam(let value): try Microsoft.Azure.OpenAI.AutoChunkingStrategyRequestParam.coder.json(value)
                case .staticChunkingStrategyRequestParam(let value): try Microsoft.Azure.OpenAI.StaticChunkingStrategyRequestParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
