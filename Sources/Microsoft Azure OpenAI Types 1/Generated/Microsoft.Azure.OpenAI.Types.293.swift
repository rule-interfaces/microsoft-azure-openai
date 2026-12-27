public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeSessionCreateRequestGAAudioInputNoiseReduction: Hashable, Sendable, JSON.Coded {
        public var type: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGAAudioInputNoiseReduction.TypeValue?

        public init(type: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGAAudioInputNoiseReduction.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGAAudioInputNoiseReduction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "near_field": .nearField
            case "far_field": .farField
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nearField: "near_field"
        case .farField: "far_field"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGAAudioInputNoiseReduction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nearField
        case farField
        case other(String)
    }
}
