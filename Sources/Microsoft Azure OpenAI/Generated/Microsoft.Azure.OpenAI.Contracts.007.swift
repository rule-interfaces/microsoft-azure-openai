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

extension MicrosoftAzureOpenAIContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Containers: Containers.Interface, Sendable {
        public protocol Interface {
            var files: MicrosoftAzureOpenAIContracts.API.Containers.Files { get }
            func list(
                _ query: MicrosoftAzureOpenAIContracts.API.Containers.Request.ListQuery
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Containers.Reply.ListHeaders, Microsoft.Azure.OpenAI.ContainerListResource>
            func create(
                _ request: MicrosoftAzureOpenAIContracts.API.Containers.Request.Create
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Containers.Reply.CreateHeaders, Microsoft.Azure.OpenAI.ContainerResource>
            func get(
                containerId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Containers.Reply.GetHeaders, Microsoft.Azure.OpenAI.ContainerResource>
            func delete(containerId: String) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Containers.Reply.DeleteHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.Containers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "containers"
        HTTP.Query.form(MicrosoftAzureOpenAIContracts.API.Containers.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Containers.Reply.ListHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.ContainerListResource.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Containers.Reply.ListHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.ContainerListResource.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "containers"
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.Containers.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Containers.Reply.CreateHeaders>, HTTP.Reply.JSON<Microsoft.Azure.OpenAI.ContainerResource.Codec>>,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Containers.Reply.CreateHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.ContainerResource.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "containers"
        \.containerId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Containers.Reply.GetHeaders>, HTTP.Reply.JSON<Microsoft.Azure.OpenAI.ContainerResource.Codec>>,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Containers.Reply.GetHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.ContainerResource.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "containers"
        \.containerId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Containers.Reply.DeleteHeaders>, HTTP.Reply.Nothing>,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Containers.Reply.DeleteHeaders.self), HTTP.Reply.Nothing()), or: Microsoft.Azure.OpenAI.Failure.refusal)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var order: MicrosoftAzureOpenAIContracts.API.Containers.Request.ListQuery.Order?
        public var after: String?
        public var before: String?

        public init(limit: Int32? = nil, order: MicrosoftAzureOpenAIContracts.API.Containers.Request.ListQuery.Order? = nil, after: String? = nil, before: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
            self.before = before
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var fileIds: [String]?
        public var expiresAfter: Microsoft.Azure.OpenAI.CreateContainerBodyExpiresAfter?
        public var skills: [Microsoft.Azure.OpenAI.ContainerSkill]?
        public var memoryLimit: MicrosoftAzureOpenAIContracts.API.Containers.Request.Create.MemoryLimit?
        public var networkPolicy: Microsoft.Azure.OpenAI.ContainerNetworkPolicyParam?

        public init(
            name: String,
            fileIds: [String]? = nil,
            expiresAfter: Microsoft.Azure.OpenAI.CreateContainerBodyExpiresAfter? = nil,
            skills: [Microsoft.Azure.OpenAI.ContainerSkill]? = nil,
            memoryLimit: MicrosoftAzureOpenAIContracts.API.Containers.Request.Create.MemoryLimit? = nil,
            networkPolicy: Microsoft.Azure.OpenAI.ContainerNetworkPolicyParam? = nil
        ) {
            self.name = name
            self.fileIds = fileIds
            self.expiresAfter = expiresAfter
            self.skills = skills
            self.memoryLimit = memoryLimit
            self.networkPolicy = networkPolicy
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers {
    public enum Reply {}
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Reply.ListHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Request.Create.MemoryLimit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1g": ._1G
            case "4g": ._4G
            case "16g": ._16G
            case "64g": ._64G
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1G: "1g"
        case ._4G: "4g"
        case ._16G: "16g"
        case ._64G: "64g"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Request.Create {
    public enum MemoryLimit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1G
        case _4G
        case _16G
        case _64G
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Reply.CreateHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Reply.GetHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Reply.DeleteHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Containers.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}
