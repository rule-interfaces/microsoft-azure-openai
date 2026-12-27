public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum RealtimeSessionCreateResponseUnion: Hashable, Sendable, JSON.Coded {
        indirect case realtimeTranscriptionSessionCreateResponse(Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateResponse)
        indirect case realtimeSessionCreateResponse(Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateResponseUnion {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("transcription") {
                    return .realtimeTranscriptionSessionCreateResponse(try Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateResponse.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("realtime") { return .realtimeSessionCreateResponse(try Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .realtimeTranscriptionSessionCreateResponse(let value): try Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateResponse.coder.json(value)
                case .realtimeSessionCreateResponse(let value): try Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
