public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum RealtimeTurnDetection: Hashable, Sendable, JSON.Coded {
        indirect case realtimeTurnDetectionServerVad(Microsoft.Azure.OpenAI.RealtimeTurnDetectionServerVad)
        indirect case realtimeTurnDetectionSemanticVad(Microsoft.Azure.OpenAI.RealtimeTurnDetectionSemanticVad)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.RealtimeTurnDetection {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("server_vad") { return .realtimeTurnDetectionServerVad(try Microsoft.Azure.OpenAI.RealtimeTurnDetectionServerVad.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("semantic_vad") {
                    return .realtimeTurnDetectionSemanticVad(try Microsoft.Azure.OpenAI.RealtimeTurnDetectionSemanticVad.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .realtimeTurnDetectionServerVad(let value): try Microsoft.Azure.OpenAI.RealtimeTurnDetectionServerVad.coder.json(value)
                case .realtimeTurnDetectionSemanticVad(let value): try Microsoft.Azure.OpenAI.RealtimeTurnDetectionSemanticVad.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
