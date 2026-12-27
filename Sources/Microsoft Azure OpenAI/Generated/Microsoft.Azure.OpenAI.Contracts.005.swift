public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import Microsoft_Azure_OpenAI_Types

extension MicrosoftAzureOpenAIContracts.API.Containers.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(
                containerId: String,
                fileId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Containers.Files.Content.Reply.GetHeaders, [Byte]>
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Content: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "containers"
        \.containerId
        "files"
        \.fileId
        "content"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Containers.Files.Content.Reply.GetHeaders>, HTTP.Reply.Octets>,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Containers.Files.Content.Reply.GetHeaders.self), HTTP.Reply.Octets()), or: Microsoft.Azure.OpenAI.Failure.refusal)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Content {
    public enum Reply {}
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Content.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Content.Reply.GetHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Content.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}
