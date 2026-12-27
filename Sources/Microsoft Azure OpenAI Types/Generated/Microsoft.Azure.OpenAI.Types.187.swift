public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum RealtimeAudioFormats: Hashable, Sendable, JSON.Coded {
        indirect case realtimeAudioFormatsAudioPcm(Microsoft.Azure.OpenAI.RealtimeAudioFormatsAudioPcm)
        indirect case realtimeAudioFormatsAudioPcmu(Microsoft.Azure.OpenAI.RealtimeAudioFormatsAudioPcmu)
        indirect case realtimeAudioFormatsAudioPcma(Microsoft.Azure.OpenAI.RealtimeAudioFormatsAudioPcma)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.RealtimeAudioFormats {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("audio/pcm") { return .realtimeAudioFormatsAudioPcm(try Microsoft.Azure.OpenAI.RealtimeAudioFormatsAudioPcm.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("audio/pcmu") { return .realtimeAudioFormatsAudioPcmu(try Microsoft.Azure.OpenAI.RealtimeAudioFormatsAudioPcmu.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("audio/pcma") { return .realtimeAudioFormatsAudioPcma(try Microsoft.Azure.OpenAI.RealtimeAudioFormatsAudioPcma.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .realtimeAudioFormatsAudioPcm(let value): try Microsoft.Azure.OpenAI.RealtimeAudioFormatsAudioPcm.coder.json(value)
                case .realtimeAudioFormatsAudioPcmu(let value): try Microsoft.Azure.OpenAI.RealtimeAudioFormatsAudioPcmu.coder.json(value)
                case .realtimeAudioFormatsAudioPcma(let value): try Microsoft.Azure.OpenAI.RealtimeAudioFormatsAudioPcma.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
