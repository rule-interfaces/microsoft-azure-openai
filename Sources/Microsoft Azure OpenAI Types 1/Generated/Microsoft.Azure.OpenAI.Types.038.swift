public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeReasoning: Hashable, Sendable, JSON.Coded {
        public var effort: Microsoft.Azure.OpenAI.RealtimeReasoning.Effort?

        public init(effort: Microsoft.Azure.OpenAI.RealtimeReasoning.Effort? = nil) {
            self.effort = effort
        }
    }
}

extension Microsoft.Azure.OpenAI.RealtimeReasoning.Effort {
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

extension Microsoft.Azure.OpenAI.RealtimeReasoning {
    public enum Effort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case minimal
        case low
        case medium
        case high
        case xhigh
        case other(String)
    }
}
