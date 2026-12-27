public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reasoning: Hashable, Sendable, JSON.Coded {
        public var effort: Microsoft.Azure.OpenAI.Reasoning.Effort?
        public var summary: Microsoft.Azure.OpenAI.Reasoning.Summary?
        public var generateSummary: Microsoft.Azure.OpenAI.Reasoning.GenerateSummary?

        public init(
            effort: Microsoft.Azure.OpenAI.Reasoning.Effort? = nil,
            summary: Microsoft.Azure.OpenAI.Reasoning.Summary? = nil,
            generateSummary: Microsoft.Azure.OpenAI.Reasoning.GenerateSummary? = nil
        ) {
            self.effort = effort
            self.summary = summary
            self.generateSummary = generateSummary
        }
    }
}

extension Microsoft.Azure.OpenAI.Reasoning.Effort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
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
        case .none: "none"
        case .minimal: "minimal"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .xhigh: "xhigh"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.Reasoning.Summary {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "concise": .concise
            case "detailed": .detailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .concise: "concise"
        case .detailed: "detailed"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.Reasoning.GenerateSummary {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "concise": .concise
            case "detailed": .detailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .concise: "concise"
        case .detailed: "detailed"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.Reasoning {
    public enum Effort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case minimal
        case low
        case medium
        case high
        case xhigh
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.Reasoning {
    public enum Summary: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case concise
        case detailed
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.Reasoning {
    public enum GenerateSummary: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case concise
        case detailed
        case other(String)
    }
}
