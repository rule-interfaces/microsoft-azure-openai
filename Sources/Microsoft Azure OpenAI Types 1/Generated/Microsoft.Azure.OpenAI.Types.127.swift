public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalGraderScoreModelSamplingParams: Hashable, Sendable, JSON.Coded {
        public var seed: Int64?
        public var topP: Double?
        public var temperature: Double?
        public var maxCompletionsTokens: Int64?
        public var reasoningEffort: Microsoft.Azure.OpenAI.EvalGraderScoreModelSamplingParams.ReasoningEffort?

        public init(
            seed: Int64? = nil,
            topP: Double? = nil,
            temperature: Double? = nil,
            maxCompletionsTokens: Int64? = nil,
            reasoningEffort: Microsoft.Azure.OpenAI.EvalGraderScoreModelSamplingParams.ReasoningEffort? = nil
        ) {
            self.seed = seed
            self.topP = topP
            self.temperature = temperature
            self.maxCompletionsTokens = maxCompletionsTokens
            self.reasoningEffort = reasoningEffort
        }
    }
}

extension Microsoft.Azure.OpenAI.EvalGraderScoreModelSamplingParams.ReasoningEffort {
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

extension Microsoft.Azure.OpenAI.EvalGraderScoreModelSamplingParams {
    public enum ReasoningEffort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case minimal
        case low
        case medium
        case high
        case xhigh
        case other(String)
    }
}
