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
    public struct VectorStores: VectorStores.Interface, Sendable {
        public protocol Interface {
            var fileBatches: MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches { get }
            var files: MicrosoftAzureOpenAIContracts.API.VectorStores.Files { get }
            func list(
                _ query: MicrosoftAzureOpenAIContracts.API.VectorStores.Request.ListQuery
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.ListHeaders, Microsoft.Azure.OpenAI.ListVectorStoresResponse>
            func create(
                _ request: MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Create
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.CreateHeaders, Microsoft.Azure.OpenAI.VectorStoreObject>
            func get(
                vectorStoreId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.GetHeaders, Microsoft.Azure.OpenAI.VectorStoreObject>
            func update(
                vectorStoreId: String,
                _ request: MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Update
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.UpdateHeaders, Microsoft.Azure.OpenAI.VectorStoreObject>
            func delete(
                vectorStoreId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.DeleteHeaders, Microsoft.Azure.OpenAI.DeleteVectorStoreResponse>
            func search(
                vectorStoreId: String,
                _ request: MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Search
            ) async throws(Microsoft.Azure.OpenAI.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.SearchHeaders, Microsoft.Azure.OpenAI.VectorStoreSearchResultsPage>
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vector_stores"
        HTTP.Query.form(MicrosoftAzureOpenAIContracts.API.VectorStores.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.ListHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.ListVectorStoresResponse.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.ListHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.ListVectorStoresResponse.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "vector_stores"
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.VectorStoreObject.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.CreateHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.VectorStoreObject.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vector_stores"
        \.vectorStoreId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.GetHeaders>, HTTP.Reply.JSON<Microsoft.Azure.OpenAI.VectorStoreObject.Codec>>,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.GetHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.VectorStoreObject.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "vector_stores"
        \.vectorStoreId
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.VectorStoreObject.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.UpdateHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.VectorStoreObject.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "vector_stores"
        \.vectorStoreId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.DeleteVectorStoreResponse.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.DeleteHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.DeleteVectorStoreResponse.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Search: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "vector_stores"
        \.vectorStoreId
        "search"
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Search.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.SearchHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.VectorStoreSearchResultsPage.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.SearchHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.VectorStoreSearchResultsPage.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var order: MicrosoftAzureOpenAIContracts.API.VectorStores.Request.ListQuery.Order?
        public var after: String?
        public var before: String?

        public init(limit: Int32? = nil, order: MicrosoftAzureOpenAIContracts.API.VectorStores.Request.ListQuery.Order? = nil, after: String? = nil, before: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
            self.before = before
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var fileIds: [String]?
        public var name: String?
        public var description: String?
        public var expiresAfter: Microsoft.Azure.OpenAI.VectorStoreExpirationAfter?
        public var chunkingStrategy: Microsoft.Azure.OpenAI.ChunkingStrategyRequestParam?
        public var metadata: JSON?

        public init(
            fileIds: [String]? = nil,
            name: String? = nil,
            description: String? = nil,
            expiresAfter: Microsoft.Azure.OpenAI.VectorStoreExpirationAfter? = nil,
            chunkingStrategy: Microsoft.Azure.OpenAI.ChunkingStrategyRequestParam? = nil,
            metadata: JSON? = nil
        ) {
            self.fileIds = fileIds
            self.name = name
            self.description = description
            self.expiresAfter = expiresAfter
            self.chunkingStrategy = chunkingStrategy
            self.metadata = metadata
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var expiresAfter: Microsoft.Azure.OpenAI.VectorStoreExpirationAfter?
        public var metadata: JSON?

        public init(name: String? = nil, expiresAfter: Microsoft.Azure.OpenAI.VectorStoreExpirationAfter? = nil, metadata: JSON? = nil) {
            self.name = name
            self.expiresAfter = expiresAfter
            self.metadata = metadata
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        public var query: MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Search.Query
        public var rewriteQuery: Bool?
        public var maxNumResults: Int64?
        public var filters: MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Search.Filters?
        public var rankingOptions: Microsoft.Azure.OpenAI.VectorStoreSearchRequestRankingOptions?

        public init(
            query: MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Search.Query,
            rewriteQuery: Bool? = nil,
            maxNumResults: Int64? = nil,
            filters: MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Search.Filters? = nil,
            rankingOptions: Microsoft.Azure.OpenAI.VectorStoreSearchRequestRankingOptions? = nil
        ) {
            self.query = query
            self.rewriteQuery = rewriteQuery
            self.maxNumResults = maxNumResults
            self.filters = filters
            self.rankingOptions = rankingOptions
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores {
    public enum Reply {}
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Reply {
    public struct SearchHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.ListHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.CreateHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.GetHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.UpdateHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.DeleteHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Search.Query {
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

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Search.Filters {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Microsoft.Azure.OpenAI.has(json, ["type", "key", "value"]) { return .comparisonFilter(try Microsoft.Azure.OpenAI.ComparisonFilter.coder.parse(json: json)) }
                if json.isObject && Microsoft.Azure.OpenAI.has(json, ["type", "filters"]) { return .compoundFilter(try Microsoft.Azure.OpenAI.CompoundFilter.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .comparisonFilter(let value): try Microsoft.Azure.OpenAI.ComparisonFilter.coder.json(value)
                case .compoundFilter(let value): try Microsoft.Azure.OpenAI.CompoundFilter.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Search {
    public enum Query: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Search {
    public enum Filters: Hashable, Sendable, JSON.Coded {
        indirect case comparisonFilter(Microsoft.Azure.OpenAI.ComparisonFilter)
        indirect case compoundFilter(Microsoft.Azure.OpenAI.CompoundFilter)
        case other(JSON)
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.SearchHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.SearchHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}
