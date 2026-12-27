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

extension MicrosoftAzureOpenAIContracts.API.VectorStores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            var content: MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Content { get }
            func list(
                vectorStoreId: String,
                _ query: MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.ListQuery
            ) async throws(Microsoft.Azure.OpenAI.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.ListHeaders, Microsoft.Azure.OpenAI.ListVectorStoreFilesResponse>
            func create(
                vectorStoreId: String,
                _ request: MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.Create
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.CreateHeaders, Microsoft.Azure.OpenAI.VectorStoreFileObject>
            func get(
                vectorStoreId: String,
                fileId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.GetHeaders, Microsoft.Azure.OpenAI.VectorStoreFileObject>
            func update(
                vectorStoreId: String,
                fileId: String,
                _ request: MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.Update
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.UpdateHeaders, Microsoft.Azure.OpenAI.VectorStoreFileObject>
            func delete(
                vectorStoreId: String,
                fileId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.DeleteHeaders, Microsoft.Azure.OpenAI.DeleteVectorStoreFileResponse>
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vector_stores"
        \.vectorStoreId
        "files"
        HTTP.Query.form(MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.ListHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.ListVectorStoreFilesResponse.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Microsoft.Azure.OpenAI.ListVectorStoreFilesResponse.coder)
            ),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "vector_stores"
        \.vectorStoreId
        "files"
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.VectorStoreFileObject.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.CreateHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.VectorStoreFileObject.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vector_stores"
        \.vectorStoreId
        "files"
        \.fileId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.GetHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.VectorStoreFileObject.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.GetHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.VectorStoreFileObject.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "vector_stores"
        \.vectorStoreId
        "files"
        \.fileId
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.VectorStoreFileObject.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.UpdateHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.VectorStoreFileObject.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "vector_stores"
        \.vectorStoreId
        "files"
        \.fileId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.DeleteVectorStoreFileResponse.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.DeleteHeaders.self),
                HTTP.Reply.JSON(Microsoft.Azure.OpenAI.DeleteVectorStoreFileResponse.coder)
            ),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var order: MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.ListQuery.Order?
        public var after: String?
        public var before: String?
        public var filter: MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.ListQuery.Filter?

        public init(
            limit: Int32? = nil,
            order: MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.ListQuery.Order? = nil,
            after: String? = nil,
            before: String? = nil,
            filter: MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.ListQuery.Filter? = nil
        ) {
            self.limit = limit
            self.order = order
            self.after = after
            self.before = before
            self.filter = filter
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var fileId: String
        public var chunkingStrategy: Microsoft.Azure.OpenAI.ChunkingStrategyRequestParam?
        public var attributes: JSON?

        public init(fileId: String, chunkingStrategy: Microsoft.Azure.OpenAI.ChunkingStrategyRequestParam? = nil, attributes: JSON? = nil) {
            self.fileId = fileId
            self.chunkingStrategy = chunkingStrategy
            self.attributes = attributes
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var attributes: JSON?

        public init(attributes: JSON? = nil) {
            self.attributes = attributes
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files {
    public enum Reply {}
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.ListQuery.Filter {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.ListQuery {
    public enum Filter: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case completed
        case failed
        case cancelled
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.ListHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.CreateHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.GetHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.UpdateHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.DeleteHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}
