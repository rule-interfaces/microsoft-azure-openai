public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudioTranscription: Hashable, Sendable, JSON.Coded {
        public var model: String?
        public var language: String?
        public var prompt: String?
        public var delay: Microsoft.Azure.OpenAI.AudioTranscription.Delay?

        public init(model: String? = nil, language: String? = nil, prompt: String? = nil, delay: Microsoft.Azure.OpenAI.AudioTranscription.Delay? = nil) {
            self.model = model
            self.language = language
            self.prompt = prompt
            self.delay = delay
        }
    }
}

extension Microsoft.Azure.OpenAI.AudioTranscription.Delay {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "minimal": .minimal
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "xhigh": .xhigh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .minimal: "minimal"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .xhigh: "xhigh"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.AudioTranscription {
    public enum Delay: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case minimal
        case low
        case medium
        case high
        case xhigh
        case other(String)
    }
}
