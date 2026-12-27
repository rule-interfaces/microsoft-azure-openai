public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponsesSamplingParams: Hashable, Sendable, JSON.Coded {
        public var maxTokens: Int32?
        public var reasoningEffort: Microsoft.Azure.OpenAI.ResponsesSamplingParams.ReasoningEffort?
        public var temperature: Double?
        public var topP: Double?
        public var seed: Int64?
        public var tools: [Microsoft.Azure.OpenAI.Tool]?
        public var text: Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSourceSamplingParamsText?

        public init(
            maxTokens: Int32? = nil,
            reasoningEffort: Microsoft.Azure.OpenAI.ResponsesSamplingParams.ReasoningEffort? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            seed: Int64? = nil,
            tools: [Microsoft.Azure.OpenAI.Tool]? = nil,
            text: Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSourceSamplingParamsText? = nil
        ) {
            self.maxTokens = maxTokens
            self.reasoningEffort = reasoningEffort
            self.temperature = temperature
            self.topP = topP
            self.seed = seed
            self.tools = tools
            self.text = text
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponsesSamplingParams.ReasoningEffort {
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

extension Microsoft.Azure.OpenAI.ResponsesSamplingParams {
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
