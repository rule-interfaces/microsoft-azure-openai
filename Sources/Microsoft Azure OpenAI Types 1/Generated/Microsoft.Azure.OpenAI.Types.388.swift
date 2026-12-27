public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeTurnDetectionSemanticVad: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.RealtimeTurnDetectionSemanticVad.TypeValue
        public var eagerness: Microsoft.Azure.OpenAI.RealtimeTurnDetectionSemanticVad.Eagerness?
        public var createResponse: Bool?
        public var interruptResponse: Bool?

        public init(eagerness: Microsoft.Azure.OpenAI.RealtimeTurnDetectionSemanticVad.Eagerness? = nil, createResponse: Bool? = nil, interruptResponse: Bool? = nil) {
            self.eagerness = eagerness
            self.createResponse = createResponse
            self.interruptResponse = interruptResponse
            self.type = .semanticVad
        }

        private init(
            type: Microsoft.Azure.OpenAI.RealtimeTurnDetectionSemanticVad.TypeValue,
            eagerness: Microsoft.Azure.OpenAI.RealtimeTurnDetectionSemanticVad.Eagerness?,
            createResponse: Bool?,
            interruptResponse: Bool?
        ) {
            self.type = type
            self.eagerness = eagerness
            self.createResponse = createResponse
            self.interruptResponse = interruptResponse
        }
    }
}

extension Microsoft.Azure.OpenAI.RealtimeTurnDetectionSemanticVad.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.RealtimeTurnDetectionSemanticVad.Eagerness {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.RealtimeTurnDetectionSemanticVad {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case semanticVad = "semantic_vad"
    }
}

extension Microsoft.Azure.OpenAI.RealtimeTurnDetectionSemanticVad {
    public enum Eagerness: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case auto
        case other(String)
    }
}
