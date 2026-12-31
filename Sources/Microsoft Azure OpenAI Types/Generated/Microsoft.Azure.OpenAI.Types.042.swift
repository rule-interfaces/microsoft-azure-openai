public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum VoiceIdsOrCustomVoice: Hashable, Sendable, JSON.Coded {
        indirect case any(Microsoft.Azure.OpenAI.VoiceIdsShared)
        indirect case object(Microsoft.Azure.OpenAI.VoiceIdsOrCustomVoice.Object)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.VoiceIdsOrCustomVoice {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Microsoft.Azure.OpenAI.has(json, ["id"]) { return .object(try Microsoft.Azure.OpenAI.VoiceIdsOrCustomVoice.Object.coder.parse(json: json)) }
                if json.isString { return .any(try Microsoft.Azure.OpenAI.VoiceIdsShared.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Microsoft.Azure.OpenAI.VoiceIdsShared.coder.json(value)
                case .object(let value): try Microsoft.Azure.OpenAI.VoiceIdsOrCustomVoice.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.VoiceIdsOrCustomVoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
