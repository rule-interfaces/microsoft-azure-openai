public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeSessionCreateRequestGA: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.TypeValue
        public var outputModalities: [Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.OutputModalities]?
        public var model: String?
        public var instructions: String?
        public var audio: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGAAudio?
        public var include: [String]?
        public var tracing: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.Tracing?
        public var tools: [Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.Tools]?
        public var toolChoice: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.ToolChoice?
        public var parallelToolCalls: Bool?
        public var reasoning: Microsoft.Azure.OpenAI.RealtimeReasoning?
        public var maxOutputTokens: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.MaxOutputTokens?
        public var truncation: Microsoft.Azure.OpenAI.RealtimeTruncation?
        public var prompt: Microsoft.Azure.OpenAI.Prompt?

        public init(
            outputModalities: [Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.OutputModalities]? = nil,
            model: String? = nil,
            instructions: String? = nil,
            audio: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGAAudio? = nil,
            include: [String]? = nil,
            tracing: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.Tracing? = nil,
            tools: [Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.Tools]? = nil,
            toolChoice: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.ToolChoice? = nil,
            parallelToolCalls: Bool? = nil,
            reasoning: Microsoft.Azure.OpenAI.RealtimeReasoning? = nil,
            maxOutputTokens: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.MaxOutputTokens? = nil,
            truncation: Microsoft.Azure.OpenAI.RealtimeTruncation? = nil,
            prompt: Microsoft.Azure.OpenAI.Prompt? = nil
        ) {
            self.outputModalities = outputModalities
            self.model = model
            self.instructions = instructions
            self.audio = audio
            self.include = include
            self.tracing = tracing
            self.tools = tools
            self.toolChoice = toolChoice
            self.parallelToolCalls = parallelToolCalls
            self.reasoning = reasoning
            self.maxOutputTokens = maxOutputTokens
            self.truncation = truncation
            self.prompt = prompt
            self.type = .realtime
        }

        private init(
            type: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.TypeValue,
            outputModalities: [Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.OutputModalities]?,
            model: String?,
            instructions: String?,
            audio: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGAAudio?,
            include: [String]?,
            tracing: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.Tracing?,
            tools: [Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.Tools]?,
            toolChoice: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.ToolChoice?,
            parallelToolCalls: Bool?,
            reasoning: Microsoft.Azure.OpenAI.RealtimeReasoning?,
            maxOutputTokens: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.MaxOutputTokens?,
            truncation: Microsoft.Azure.OpenAI.RealtimeTruncation?,
            prompt: Microsoft.Azure.OpenAI.Prompt?
        ) {
            self.type = type
            self.outputModalities = outputModalities
            self.model = model
            self.instructions = instructions
            self.audio = audio
            self.include = include
            self.tracing = tracing
            self.tools = tools
            self.toolChoice = toolChoice
            self.parallelToolCalls = parallelToolCalls
            self.reasoning = reasoning
            self.maxOutputTokens = maxOutputTokens
            self.truncation = truncation
            self.prompt = prompt
        }
    }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.OutputModalities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "audio": .audio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .audio: "audio"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.Tracing {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("auto")].contains(json) { return .auto(try String.coder.parse(json: json)) }
                if json.isObject { return .realtimeSessionCreateRequestGaTracing(try Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGATracing.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auto(let value): try String.coder.json(value)
                case .realtimeSessionCreateRequestGaTracing(let value): try Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGATracing.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.Tools {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("mcp") { return .mcpTool(try Microsoft.Azure.OpenAI.MCPTool.coder.parse(json: json)) }
                if json.isObject { return .realtimeFunctionTool(try Microsoft.Azure.OpenAI.RealtimeFunctionTool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .realtimeFunctionTool(let value): try Microsoft.Azure.OpenAI.RealtimeFunctionTool.coder.json(value)
                case .mcpTool(let value): try Microsoft.Azure.OpenAI.MCPTool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.ToolChoice.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "auto": .auto
            case "required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .auto: "auto"
        case .required: "required"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.ToolChoice {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("function") { return .toolChoiceFunction(try Microsoft.Azure.OpenAI.ToolChoiceFunction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp") { return .toolChoiceMcp(try Microsoft.Azure.OpenAI.ToolChoiceMCP.coder.parse(json: json)) }
                if json.isString && [.string("none"), .string("auto"), .string("required")].contains(json) {
                    return .choice(try Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.ToolChoice.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.ToolChoice.Choice.coder.json(value)
                case .toolChoiceFunction(let value): try Microsoft.Azure.OpenAI.ToolChoiceFunction.coder.json(value)
                case .toolChoiceMcp(let value): try Microsoft.Azure.OpenAI.ToolChoiceMCP.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.ToolChoice {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case auto
        case required
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.MaxOutputTokens {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("inf")].contains(json) { return .inf(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .inf(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case realtime
    }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA {
    public enum OutputModalities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case audio
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA {
    public enum Tracing: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case realtimeSessionCreateRequestGaTracing(Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGATracing)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case realtimeFunctionTool(Microsoft.Azure.OpenAI.RealtimeFunctionTool)
        indirect case mcpTool(Microsoft.Azure.OpenAI.MCPTool)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA {
    public enum ToolChoice: Hashable, Sendable, JSON.Coded {
        indirect case choice(Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA.ToolChoice.Choice)
        indirect case toolChoiceFunction(Microsoft.Azure.OpenAI.ToolChoiceFunction)
        indirect case toolChoiceMcp(Microsoft.Azure.OpenAI.ToolChoiceMCP)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA {
    public enum MaxOutputTokens: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case inf(String)
        case other(JSON)
    }
}
