public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Response: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: Microsoft.Azure.OpenAI.Response.Object
        public var createdAt: Int64
        public var output: [Microsoft.Azure.OpenAI.OutputItem]
        public var parallelToolCalls: Bool
        public var metadata: JSON?
        public var topLogprobs: Int64?
        public var temperature: Double?
        public var topP: Double?
        public var user: String?
        public var safetyIdentifier: String?
        public var promptCacheKey: String?
        public var promptCacheRetention: Microsoft.Azure.OpenAI.Response.PromptCacheRetention?
        public var previousResponseId: String?
        public var model: String?
        public var reasoning: Microsoft.Azure.OpenAI.Reasoning?
        public var background: Bool?
        public var maxToolCalls: Int64?
        public var text: Microsoft.Azure.OpenAI.ResponseTextParam?
        public var tools: [Microsoft.Azure.OpenAI.Tool]?
        public var toolChoice: Microsoft.Azure.OpenAI.Response.ToolChoice?
        public var prompt: Microsoft.Azure.OpenAI.Prompt?
        public var truncation: Microsoft.Azure.OpenAI.Response.Truncation?
        public var status: Microsoft.Azure.OpenAI.Response.Status?
        public var completedAt: Int64?
        public var error: Microsoft.Azure.OpenAI.ResponseError?
        public var incompleteDetails: Microsoft.Azure.OpenAI.ResponseIncompleteDetails?
        public var instructions: Microsoft.Azure.OpenAI.Response.Instructions?
        public var outputText: String?
        public var usage: Microsoft.Azure.OpenAI.ResponseUsage?
        public var conversation: Microsoft.Azure.OpenAI.ConversationReference?
        public var maxOutputTokens: Int64?
        public var contentFilters: [Microsoft.Azure.OpenAI.ContentFilterForResponsesAPI]?
        public var store: Bool?

        @inline(never)
        public init(
            id: String,
            createdAt: Int64,
            output: [Microsoft.Azure.OpenAI.OutputItem],
            parallelToolCalls: Bool,
            metadata: JSON? = nil,
            topLogprobs: Int64? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            user: String? = nil,
            safetyIdentifier: String? = nil,
            promptCacheKey: String? = nil,
            promptCacheRetention: Microsoft.Azure.OpenAI.Response.PromptCacheRetention? = nil,
            previousResponseId: String? = nil,
            model: String? = nil,
            reasoning: Microsoft.Azure.OpenAI.Reasoning? = nil,
            background: Bool? = nil,
            maxToolCalls: Int64? = nil,
            text: Microsoft.Azure.OpenAI.ResponseTextParam? = nil,
            tools: [Microsoft.Azure.OpenAI.Tool]? = nil,
            toolChoice: Microsoft.Azure.OpenAI.Response.ToolChoice? = nil,
            prompt: Microsoft.Azure.OpenAI.Prompt? = nil,
            truncation: Microsoft.Azure.OpenAI.Response.Truncation? = nil,
            status: Microsoft.Azure.OpenAI.Response.Status? = nil,
            completedAt: Int64? = nil,
            error: Microsoft.Azure.OpenAI.ResponseError? = nil,
            incompleteDetails: Microsoft.Azure.OpenAI.ResponseIncompleteDetails? = nil,
            instructions: Microsoft.Azure.OpenAI.Response.Instructions? = nil,
            outputText: String? = nil,
            usage: Microsoft.Azure.OpenAI.ResponseUsage? = nil,
            conversation: Microsoft.Azure.OpenAI.ConversationReference? = nil,
            maxOutputTokens: Int64? = nil,
            contentFilters: [Microsoft.Azure.OpenAI.ContentFilterForResponsesAPI]? = nil,
            store: Bool? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.output = output
            self.parallelToolCalls = parallelToolCalls
            self.metadata = metadata
            self.topLogprobs = topLogprobs
            self.temperature = temperature
            self.topP = topP
            self.user = user
            self.safetyIdentifier = safetyIdentifier
            self.promptCacheKey = promptCacheKey
            self.promptCacheRetention = promptCacheRetention
            self.previousResponseId = previousResponseId
            self.model = model
            self.reasoning = reasoning
            self.background = background
            self.maxToolCalls = maxToolCalls
            self.text = text
            self.tools = tools
            self.toolChoice = toolChoice
            self.prompt = prompt
            self.truncation = truncation
            self.status = status
            self.completedAt = completedAt
            self.error = error
            self.incompleteDetails = incompleteDetails
            self.instructions = instructions
            self.outputText = outputText
            self.usage = usage
            self.conversation = conversation
            self.maxOutputTokens = maxOutputTokens
            self.contentFilters = contentFilters
            self.store = store
            self.object = .response
        }

        private init(
            id: String,
            object: Microsoft.Azure.OpenAI.Response.Object,
            createdAt: Int64,
            output: [Microsoft.Azure.OpenAI.OutputItem],
            parallelToolCalls: Bool,
            metadata: JSON?,
            topLogprobs: Int64?,
            temperature: Double?,
            topP: Double?,
            user: String?,
            safetyIdentifier: String?,
            promptCacheKey: String?,
            promptCacheRetention: Microsoft.Azure.OpenAI.Response.PromptCacheRetention?,
            previousResponseId: String?,
            model: String?,
            reasoning: Microsoft.Azure.OpenAI.Reasoning?,
            background: Bool?,
            maxToolCalls: Int64?,
            text: Microsoft.Azure.OpenAI.ResponseTextParam?,
            tools: [Microsoft.Azure.OpenAI.Tool]?,
            toolChoice: Microsoft.Azure.OpenAI.Response.ToolChoice?,
            prompt: Microsoft.Azure.OpenAI.Prompt?,
            truncation: Microsoft.Azure.OpenAI.Response.Truncation?,
            status: Microsoft.Azure.OpenAI.Response.Status?,
            completedAt: Int64?,
            error: Microsoft.Azure.OpenAI.ResponseError?,
            incompleteDetails: Microsoft.Azure.OpenAI.ResponseIncompleteDetails?,
            instructions: Microsoft.Azure.OpenAI.Response.Instructions?,
            outputText: String?,
            usage: Microsoft.Azure.OpenAI.ResponseUsage?,
            conversation: Microsoft.Azure.OpenAI.ConversationReference?,
            maxOutputTokens: Int64?,
            contentFilters: [Microsoft.Azure.OpenAI.ContentFilterForResponsesAPI]?,
            store: Bool?
        ) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.output = output
            self.parallelToolCalls = parallelToolCalls
            self.metadata = metadata
            self.topLogprobs = topLogprobs
            self.temperature = temperature
            self.topP = topP
            self.user = user
            self.safetyIdentifier = safetyIdentifier
            self.promptCacheKey = promptCacheKey
            self.promptCacheRetention = promptCacheRetention
            self.previousResponseId = previousResponseId
            self.model = model
            self.reasoning = reasoning
            self.background = background
            self.maxToolCalls = maxToolCalls
            self.text = text
            self.tools = tools
            self.toolChoice = toolChoice
            self.prompt = prompt
            self.truncation = truncation
            self.status = status
            self.completedAt = completedAt
            self.error = error
            self.incompleteDetails = incompleteDetails
            self.instructions = instructions
            self.outputText = outputText
            self.usage = usage
            self.conversation = conversation
            self.maxOutputTokens = maxOutputTokens
            self.contentFilters = contentFilters
            self.store = store
        }
    }
}

extension Microsoft.Azure.OpenAI.Response.PromptCacheRetention {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_memory": .inMemory
            case "24h": ._24H
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inMemory: "in_memory"
        case ._24H: "24h"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.Response.ToolChoice.Choice {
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

extension Microsoft.Azure.OpenAI.Response.ToolChoice {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("none"), .string("auto"), .string("required")].contains(json) {
                    return .choice(try Microsoft.Azure.OpenAI.Response.ToolChoice.Choice.coder.parse(json: json))
                }
                if json.isObject { return .any(try Microsoft.Azure.OpenAI.ToolChoiceParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Microsoft.Azure.OpenAI.Response.ToolChoice.Choice.coder.json(value)
                case .any(let value): try Microsoft.Azure.OpenAI.ToolChoiceParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.Response.ToolChoice {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case auto
        case required
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.Response.Truncation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.Response.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.Response.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "failed": .failed
            case "in_progress": .inProgress
            case "cancelled": .cancelled
            case "queued": .queued
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .failed: "failed"
        case .inProgress: "in_progress"
        case .cancelled: "cancelled"
        case .queued: "queued"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.Response.Instructions {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Microsoft.Azure.OpenAI.InputItem.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Microsoft.Azure.OpenAI.InputItem.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.Response {
    public enum PromptCacheRetention: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inMemory
        case _24H
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.Response {
    public enum ToolChoice: Hashable, Sendable, JSON.Coded {
        indirect case choice(Microsoft.Azure.OpenAI.Response.ToolChoice.Choice)
        indirect case any(Microsoft.Azure.OpenAI.ToolChoiceParam)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.Response {
    public enum Truncation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case disabled
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.Response {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case response
    }
}

extension Microsoft.Azure.OpenAI.Response {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case failed
        case inProgress
        case cancelled
        case queued
        case incomplete
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.Response {
    public enum Instructions: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Microsoft.Azure.OpenAI.InputItem])
        case other(JSON)
    }
}
