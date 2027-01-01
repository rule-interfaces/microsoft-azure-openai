public import Async_Sequence
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension MicrosoftAzureOpenAIContracts.API.Chat {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Completions: Completions.Interface, Sendable {
        public protocol Interface {
            func createStream(
                _ request: MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> Async.Sequence.Witness<Microsoft.Azure.OpenAI.CreateChatCompletionStreamResponse, Microsoft.Azure.OpenAI.Failure>
            func create(
                _ request: MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create
            ) async throws(Microsoft.Azure.OpenAI.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Chat.Completions.Reply.CreateHeaders, Microsoft.Azure.OpenAI.CreateChatCompletionResponse>
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Chat.Completions: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.Chat.Completions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "chat/completions"
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.self, marking: "stream", as: false)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Chat.Completions.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.CreateChatCompletionResponse.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Chat.Completions.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Microsoft.Azure.OpenAI.CreateChatCompletionResponse.coder)
            ),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Chat.Completions.CreateStream: HTTP.Streaming {
    public typealias Part = Microsoft.Azure.OpenAI.CreateChatCompletionStreamResponse

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "chat/completions"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .word("[DONE]")) }
}

extension MicrosoftAzureOpenAIContracts.API.Chat.Completions {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var messages: [Microsoft.Azure.OpenAI.ChatCompletionRequestMessage]
        public var model: String
        public var metadata: JSON?
        public var topLogprobs: Int64?
        public var temperature: Double?
        public var topP: Double?
        public var user: String?
        public var safetyIdentifier: String?
        public var promptCacheKey: String?
        public var promptCacheRetention: MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.PromptCacheRetention?
        public var modalities: [MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.Modalities]?
        public var verbosity: MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.Verbosity?
        public var reasoningEffort: MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.ReasoningEffort?
        public var maxCompletionTokens: Int64?
        public var frequencyPenalty: Double?
        public var presencePenalty: Double?
        public var responseFormat: Microsoft.Azure.OpenAI.CreateChatCompletionRequestResponseFormat?
        public var audio: Microsoft.Azure.OpenAI.CreateChatCompletionRequestAudio?
        public var store: Bool?
        public var stop: Microsoft.Azure.OpenAI.StopConfiguration?
        public var logitBias: JSON?
        public var logprobs: Bool?
        public var maxTokens: Int64?
        public var n: Int64?
        public var prediction: Microsoft.Azure.OpenAI.PredictionContent?
        public var seed: Int64?
        public var streamOptions: Microsoft.Azure.OpenAI.ChatCompletionStreamOptions?
        public var tools: [MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.Tools]?
        public var toolChoice: Microsoft.Azure.OpenAI.ChatCompletionToolChoiceOption?
        public var parallelToolCalls: Bool?
        public var functionCall: MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.FunctionCall?
        public var functions: [Microsoft.Azure.OpenAI.ChatCompletionFunctions]?
        public var userSecurityContext: Microsoft.Azure.OpenAI.UserSecurityContext?

        public init(
            messages: [Microsoft.Azure.OpenAI.ChatCompletionRequestMessage],
            model: String,
            metadata: JSON? = nil,
            topLogprobs: Int64? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            user: String? = nil,
            safetyIdentifier: String? = nil,
            promptCacheKey: String? = nil,
            promptCacheRetention: MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.PromptCacheRetention? = nil,
            modalities: [MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.Modalities]? = nil,
            verbosity: MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.Verbosity? = nil,
            reasoningEffort: MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.ReasoningEffort? = nil,
            maxCompletionTokens: Int64? = nil,
            frequencyPenalty: Double? = nil,
            presencePenalty: Double? = nil,
            responseFormat: Microsoft.Azure.OpenAI.CreateChatCompletionRequestResponseFormat? = nil,
            audio: Microsoft.Azure.OpenAI.CreateChatCompletionRequestAudio? = nil,
            store: Bool? = nil,
            stop: Microsoft.Azure.OpenAI.StopConfiguration? = nil,
            logitBias: JSON? = nil,
            logprobs: Bool? = nil,
            maxTokens: Int64? = nil,
            n: Int64? = nil,
            prediction: Microsoft.Azure.OpenAI.PredictionContent? = nil,
            seed: Int64? = nil,
            streamOptions: Microsoft.Azure.OpenAI.ChatCompletionStreamOptions? = nil,
            tools: [MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.Tools]? = nil,
            toolChoice: Microsoft.Azure.OpenAI.ChatCompletionToolChoiceOption? = nil,
            parallelToolCalls: Bool? = nil,
            functionCall: MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.FunctionCall? = nil,
            functions: [Microsoft.Azure.OpenAI.ChatCompletionFunctions]? = nil,
            userSecurityContext: Microsoft.Azure.OpenAI.UserSecurityContext? = nil
        ) {
            self.messages = messages
            self.model = model
            self.metadata = metadata
            self.topLogprobs = topLogprobs
            self.temperature = temperature
            self.topP = topP
            self.user = user
            self.safetyIdentifier = safetyIdentifier
            self.promptCacheKey = promptCacheKey
            self.promptCacheRetention = promptCacheRetention
            self.modalities = modalities
            self.verbosity = verbosity
            self.reasoningEffort = reasoningEffort
            self.maxCompletionTokens = maxCompletionTokens
            self.frequencyPenalty = frequencyPenalty
            self.presencePenalty = presencePenalty
            self.responseFormat = responseFormat
            self.audio = audio
            self.store = store
            self.stop = stop
            self.logitBias = logitBias
            self.logprobs = logprobs
            self.maxTokens = maxTokens
            self.n = n
            self.prediction = prediction
            self.seed = seed
            self.streamOptions = streamOptions
            self.tools = tools
            self.toolChoice = toolChoice
            self.parallelToolCalls = parallelToolCalls
            self.functionCall = functionCall
            self.functions = functions
            self.userSecurityContext = userSecurityContext
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Chat.Completions {
    public enum Reply {}
}

extension MicrosoftAzureOpenAIContracts.API.Chat.Completions.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.PromptCacheRetention {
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

extension MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.Modalities {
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

extension MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.Verbosity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.ReasoningEffort {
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

extension MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.Tools {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("function") { return .chatCompletionTool(try Microsoft.Azure.OpenAI.ChatCompletionTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom") { return .customToolChatCompletions(try Microsoft.Azure.OpenAI.CustomToolChatCompletions.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chatCompletionTool(let value): try Microsoft.Azure.OpenAI.ChatCompletionTool.coder.json(value)
                case .customToolChatCompletions(let value): try Microsoft.Azure.OpenAI.CustomToolChatCompletions.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.FunctionCall.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.FunctionCall {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("none"), .string("auto")].contains(json) {
                    return .choice(try MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.FunctionCall.Choice.coder.parse(json: json))
                }
                if json.isObject && Microsoft.Azure.OpenAI.has(json, ["name"]) {
                    return .chatCompletionFunctionCallOption(try Microsoft.Azure.OpenAI.ChatCompletionFunctionCallOption.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.FunctionCall.Choice.coder.json(value)
                case .chatCompletionFunctionCallOption(let value): try Microsoft.Azure.OpenAI.ChatCompletionFunctionCallOption.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.FunctionCall {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case auto
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create {
    public enum PromptCacheRetention: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inMemory
        case _24H
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create {
    public enum Modalities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case audio
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create {
    public enum Verbosity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create {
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

extension MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case chatCompletionTool(Microsoft.Azure.OpenAI.ChatCompletionTool)
        indirect case customToolChatCompletions(Microsoft.Azure.OpenAI.CustomToolChatCompletions)
        case other(JSON)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create {
    public enum FunctionCall: Hashable, Sendable, JSON.Coded {
        indirect case choice(MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.FunctionCall.Choice)
        indirect case chatCompletionFunctionCallOption(Microsoft.Azure.OpenAI.ChatCompletionFunctionCallOption)
        case other(JSON)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Chat.Completions.Reply.CreateHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Chat.Completions.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}
