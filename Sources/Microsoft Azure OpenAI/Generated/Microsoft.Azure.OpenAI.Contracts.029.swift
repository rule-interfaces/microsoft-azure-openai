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
    public struct ClientSecrets: ClientSecrets.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets.Request.Create
            ) async throws(Microsoft.Azure.OpenAI.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets.Reply.CreateHeaders, Microsoft.Azure.OpenAI.RealtimeCreateClientSecretResponse>
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "realtime/client_secrets"
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.RealtimeCreateClientSecretResponse.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Microsoft.Azure.OpenAI.RealtimeCreateClientSecretResponse.coder)
            ),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var expiresAfter: Microsoft.Azure.OpenAI.RealtimeCreateClientSecretRequestExpiresAfter?
        public var session: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestUnion?

        public init(expiresAfter: Microsoft.Azure.OpenAI.RealtimeCreateClientSecretRequestExpiresAfter? = nil, session: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestUnion? = nil) {
            self.expiresAfter = expiresAfter
            self.session = session
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets {
    public enum Reply {}
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets.Reply.CreateHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}
