public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum RealtimeSessionCreateRequestUnion: Hashable, Sendable, JSON.Coded {
        indirect case realtimeTranscriptionSessionCreateRequestGa(Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateRequestGA)
        indirect case realtimeSessionCreateRequestGa(Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestUnion {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("transcription") {
                    return .realtimeTranscriptionSessionCreateRequestGa(try Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateRequestGA.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("realtime") { return .realtimeSessionCreateRequestGa(try Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .realtimeTranscriptionSessionCreateRequestGa(let value): try Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateRequestGA.coder.json(value)
                case .realtimeSessionCreateRequestGa(let value): try Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
