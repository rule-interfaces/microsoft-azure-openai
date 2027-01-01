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

extension MicrosoftAzureOpenAIContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Completions: Completions.Interface, Sendable {
        public protocol Interface {
            func createStream(
                _ request: MicrosoftAzureOpenAIContracts.API.Completions.Request.Create
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> Async.Sequence.Witness<Microsoft.Azure.OpenAI.CreateCompletionResponse, Microsoft.Azure.OpenAI.Failure>
            func create(
                _ request: MicrosoftAzureOpenAIContracts.API.Completions.Request.Create
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Completions.Reply.CreateHeaders, Microsoft.Azure.OpenAI.CreateCompletionResponse>
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Completions: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.Completions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "completions"
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.Completions.Request.Create.self, marking: "stream", as: false)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Completions.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.CreateCompletionResponse.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Completions.Reply.CreateHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.CreateCompletionResponse.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Completions.CreateStream: HTTP.Streaming {
    public typealias Part = Microsoft.Azure.OpenAI.CreateCompletionResponse

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "completions"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.Completions.Request.Create.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .word("[DONE]")) }
}

extension MicrosoftAzureOpenAIContracts.API.Completions {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.Completions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var bestOf: Int64?
        public var echo: Bool?
        public var frequencyPenalty: Double?
        public var logitBias: JSON?
        public var logprobs: Int64?
        public var maxTokens: Int64?
        public var n: Int64?
        public var presencePenalty: Double?
        public var seed: Int64?
        public var stop: Microsoft.Azure.OpenAI.StopConfiguration?
        public var streamOptions: Microsoft.Azure.OpenAI.ChatCompletionStreamOptions?
        public var suffix: String?
        public var temperature: Double?
        public var topP: Double?
        public var user: String?
        public var prompt: MicrosoftAzureOpenAIContracts.API.Completions.Request.Create.Prompt?

        public init(
            model: String,
            bestOf: Int64? = nil,
            echo: Bool? = nil,
            frequencyPenalty: Double? = nil,
            logitBias: JSON? = nil,
            logprobs: Int64? = nil,
            maxTokens: Int64? = nil,
            n: Int64? = nil,
            presencePenalty: Double? = nil,
            seed: Int64? = nil,
            stop: Microsoft.Azure.OpenAI.StopConfiguration? = nil,
            streamOptions: Microsoft.Azure.OpenAI.ChatCompletionStreamOptions? = nil,
            suffix: String? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            user: String? = nil,
            prompt: MicrosoftAzureOpenAIContracts.API.Completions.Request.Create.Prompt? = nil
        ) {
            self.model = model
            self.bestOf = bestOf
            self.echo = echo
            self.frequencyPenalty = frequencyPenalty
            self.logitBias = logitBias
            self.logprobs = logprobs
            self.maxTokens = maxTokens
            self.n = n
            self.presencePenalty = presencePenalty
            self.seed = seed
            self.stop = stop
            self.streamOptions = streamOptions
            self.suffix = suffix
            self.temperature = temperature
            self.topP = topP
            self.user = user
            self.prompt = prompt
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Completions {
    public enum Reply {}
}

extension MicrosoftAzureOpenAIContracts.API.Completions.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Completions.Request.Create.Prompt {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Completions.Request.Create {
    public enum Prompt: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Completions.Reply.CreateHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Completions.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}
