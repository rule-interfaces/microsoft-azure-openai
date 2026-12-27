import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension MicrosoftAzureOpenAIContracts.API.Realtime {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create
            ) async throws(Microsoft.Azure.OpenAI.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Reply.CreateHeaders, Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse>
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Sessions: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "realtime/sessions"
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse.coder)
            ),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Sessions {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var clientSecret: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestClientSecret
        public var modalities: [MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create.Modalities]?
        public var instructions: String?
        public var voice: Microsoft.Azure.OpenAI.VoiceIdsOrCustomVoice?
        public var inputAudioFormat: String?
        public var outputAudioFormat: String?
        public var inputAudioTranscription: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestInputAudioTranscription?
        public var speed: Double?
        public var tracing: MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create.Tracing?
        public var turnDetection: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestTurnDetection?
        public var tools: [Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestTools]?
        public var toolChoice: String?
        public var temperature: Double?
        public var maxResponseOutputTokens: MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create.MaxResponseOutputTokens?
        public var truncation: Microsoft.Azure.OpenAI.RealtimeTruncation?
        public var prompt: Microsoft.Azure.OpenAI.Prompt?

        public init(
            clientSecret: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestClientSecret,
            modalities: [MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create.Modalities]? = nil,
            instructions: String? = nil,
            voice: Microsoft.Azure.OpenAI.VoiceIdsOrCustomVoice? = nil,
            inputAudioFormat: String? = nil,
            outputAudioFormat: String? = nil,
            inputAudioTranscription: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestInputAudioTranscription? = nil,
            speed: Double? = nil,
            tracing: MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create.Tracing? = nil,
            turnDetection: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestTurnDetection? = nil,
            tools: [Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestTools]? = nil,
            toolChoice: String? = nil,
            temperature: Double? = nil,
            maxResponseOutputTokens: MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create.MaxResponseOutputTokens? = nil,
            truncation: Microsoft.Azure.OpenAI.RealtimeTruncation? = nil,
            prompt: Microsoft.Azure.OpenAI.Prompt? = nil
        ) {
            self.clientSecret = clientSecret
            self.modalities = modalities
            self.instructions = instructions
            self.voice = voice
            self.inputAudioFormat = inputAudioFormat
            self.outputAudioFormat = outputAudioFormat
            self.inputAudioTranscription = inputAudioTranscription
            self.speed = speed
            self.tracing = tracing
            self.turnDetection = turnDetection
            self.tools = tools
            self.toolChoice = toolChoice
            self.temperature = temperature
            self.maxResponseOutputTokens = maxResponseOutputTokens
            self.truncation = truncation
            self.prompt = prompt
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Sessions {
    public enum Reply {}
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create.Modalities {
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

extension MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create.Tracing {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("auto")].contains(json) { return .auto(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create.Tracing.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auto(let value): try String.coder.json(value)
                case .object(let value): try MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create.Tracing.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create.Tracing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var workflowName: String?
        public var groupId: String?
        public var metadata: JSON?

        public init(workflowName: String? = nil, groupId: String? = nil, metadata: JSON? = nil) {
            self.workflowName = workflowName
            self.groupId = groupId
            self.metadata = metadata
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create.MaxResponseOutputTokens {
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

extension MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create {
    public enum Modalities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case audio
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create {
    public enum Tracing: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case object(MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create.Tracing.Object)
        case other(JSON)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create {
    public enum MaxResponseOutputTokens: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case inf(String)
        case other(JSON)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Reply.CreateHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}
