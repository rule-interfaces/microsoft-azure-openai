import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
import JSON
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension MicrosoftAzureOpenAIContracts.API.Containers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            var content: MicrosoftAzureOpenAIContracts.API.Containers.Files.Content { get }
            func list(
                containerId: String,
                _ query: MicrosoftAzureOpenAIContracts.API.Containers.Files.Request.ListQuery
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.ListHeaders, Microsoft.Azure.OpenAI.ContainerFileListResource>
            func create(
                containerId: String,
                _ request: MicrosoftAzureOpenAIContracts.API.Containers.Files.Request.Create
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.CreateHeaders, Microsoft.Azure.OpenAI.ContainerFileResource>
            func get(
                containerId: String,
                fileId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.GetHeaders, Microsoft.Azure.OpenAI.ContainerFileResource>
            func delete(
                containerId: String,
                fileId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.DeleteHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "containers"
        \.containerId
        "files"
        HTTP.Query.form(MicrosoftAzureOpenAIContracts.API.Containers.Files.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.ListHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.ContainerFileListResource.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.ListHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.ContainerFileListResource.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "containers"
        \.containerId
        "files"
        HTTP.Body.multipart(MicrosoftAzureOpenAIContracts.API.Containers.Files.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.ContainerFileResource.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.CreateHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.ContainerFileResource.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "containers"
        \.containerId
        "files"
        \.fileId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.GetHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.ContainerFileResource.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.GetHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.ContainerFileResource.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "containers"
        \.containerId
        "files"
        \.fileId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.DeleteHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.DeleteHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.OpenAI.Failure.refusal)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var order: MicrosoftAzureOpenAIContracts.API.Containers.Files.Request.ListQuery.Order?
        public var after: String?
        public var before: String?

        public init(limit: Int32? = nil, order: MicrosoftAzureOpenAIContracts.API.Containers.Files.Request.ListQuery.Order? = nil, after: String? = nil, before: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
            self.before = before
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File?
        public var fileId: String?

        public init(file: HTTP.Body.Multipart.File? = nil, fileId: String? = nil) {
            self.file = file
            self.fileId = fileId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files {
    public enum Reply {}
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.ListHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(file: files["file"]?.first, fileId: values.fileId)
    }

    public var values: Values { .init(fileId: fileId) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = file.map { [$0] }
        return parts
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var fileId: String?

        public init(fileId: String? = nil) {
            self.fileId = fileId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.CreateHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.GetHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.DeleteHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}
