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
    public struct TranscriptionSessions: TranscriptionSessions.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Request.Create
            ) async throws(Microsoft.Azure.OpenAI.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Reply.CreateHeaders, Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateResponse>
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "realtime/transcription_sessions"
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateResponse.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateResponse.coder)
            ),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var turnDetection: Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateRequestTurnDetection?
        public var inputAudioNoiseReduction: Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateRequestInputAudioNoiseReduction?
        public var inputAudioFormat: MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Request.Create.InputAudioFormat?
        public var inputAudioTranscription: Microsoft.Azure.OpenAI.AudioTranscription?
        public var include: [String]?

        public init(
            turnDetection: Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateRequestTurnDetection? = nil,
            inputAudioNoiseReduction: Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateRequestInputAudioNoiseReduction? = nil,
            inputAudioFormat: MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Request.Create.InputAudioFormat? = nil,
            inputAudioTranscription: Microsoft.Azure.OpenAI.AudioTranscription? = nil,
            include: [String]? = nil
        ) {
            self.turnDetection = turnDetection
            self.inputAudioNoiseReduction = inputAudioNoiseReduction
            self.inputAudioFormat = inputAudioFormat
            self.inputAudioTranscription = inputAudioTranscription
            self.include = include
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions {
    public enum Reply {}
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Request.Create.InputAudioFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pcm16": .pcm16
            case "g711_ulaw": .g711Ulaw
            case "g711_alaw": .g711Alaw
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pcm16: "pcm16"
        case .g711Ulaw: "g711_ulaw"
        case .g711Alaw: "g711_alaw"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Request.Create {
    public enum InputAudioFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pcm16
        case g711Ulaw
        case g711Alaw
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Reply.CreateHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}
