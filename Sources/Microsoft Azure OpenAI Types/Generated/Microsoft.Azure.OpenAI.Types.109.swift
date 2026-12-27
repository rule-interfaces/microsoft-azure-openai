public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompletionsSamplingParams: Hashable, Sendable, JSON.Coded {
        public var maxTokens: Int32?
        public var reasoningEffort: Microsoft.Azure.OpenAI.CompletionsSamplingParams.ReasoningEffort?
        public var temperature: Double?
        public var maxCompletionTokens: Int64?
        public var topP: Double?
        public var seed: Int64?
        public var responseFormat: Microsoft.Azure.OpenAI.CompletionsSamplingParams.ResponseFormat?
        public var tools: [Microsoft.Azure.OpenAI.ChatCompletionTool]?

        public init(
            maxTokens: Int32? = nil,
            reasoningEffort: Microsoft.Azure.OpenAI.CompletionsSamplingParams.ReasoningEffort? = nil,
            temperature: Double? = nil,
            maxCompletionTokens: Int64? = nil,
            topP: Double? = nil,
            seed: Int64? = nil,
            responseFormat: Microsoft.Azure.OpenAI.CompletionsSamplingParams.ResponseFormat? = nil,
            tools: [Microsoft.Azure.OpenAI.ChatCompletionTool]? = nil
        ) {
            self.maxTokens = maxTokens
            self.reasoningEffort = reasoningEffort
            self.temperature = temperature
            self.maxCompletionTokens = maxCompletionTokens
            self.topP = topP
            self.seed = seed
            self.responseFormat = responseFormat
            self.tools = tools
        }
    }
}

extension Microsoft.Azure.OpenAI.CompletionsSamplingParams.ReasoningEffort {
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

extension Microsoft.Azure.OpenAI.CompletionsSamplingParams.ResponseFormat {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("json_schema") { return .responseFormatJsonSchema(try Microsoft.Azure.OpenAI.ResponseFormatJsonSchema.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .responseFormatText(try Microsoft.Azure.OpenAI.ResponseFormatText.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("json_object") { return .responseFormatJsonObject(try Microsoft.Azure.OpenAI.ResponseFormatJsonObject.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .responseFormatText(let value): try Microsoft.Azure.OpenAI.ResponseFormatText.coder.json(value)
                case .responseFormatJsonSchema(let value): try Microsoft.Azure.OpenAI.ResponseFormatJsonSchema.coder.json(value)
                case .responseFormatJsonObject(let value): try Microsoft.Azure.OpenAI.ResponseFormatJsonObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.CompletionsSamplingParams {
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

extension Microsoft.Azure.OpenAI.CompletionsSamplingParams {
    public enum ResponseFormat: Hashable, Sendable, JSON.Coded {
        indirect case responseFormatText(Microsoft.Azure.OpenAI.ResponseFormatText)
        indirect case responseFormatJsonSchema(Microsoft.Azure.OpenAI.ResponseFormatJsonSchema)
        indirect case responseFormatJsonObject(Microsoft.Azure.OpenAI.ResponseFormatJsonObject)
        case other(JSON)
    }
}
