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
import JSON
public import Microsoft_Azure_OpenAI_Types

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            func list(
                vectorStoreId: String,
                batchId: String,
                _ query: MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Request.ListQuery
            ) async throws(Microsoft.Azure.OpenAI.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Reply.ListHeaders, Microsoft.Azure.OpenAI.ListVectorStoreFilesResponse>
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vector_stores"
        \.vectorStoreId
        "file_batches"
        \.batchId
        "files"
        HTTP.Query.form(MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Reply.ListHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.ListVectorStoreFilesResponse.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Microsoft.Azure.OpenAI.ListVectorStoreFilesResponse.coder)
            ),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var order: MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Request.ListQuery.Order?
        public var after: String?
        public var before: String?
        public var filter: MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Request.ListQuery.Filter?

        public init(
            limit: Int32? = nil,
            order: MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Request.ListQuery.Order? = nil,
            after: String? = nil,
            before: String? = nil,
            filter: MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Request.ListQuery.Filter? = nil
        ) {
            self.limit = limit
            self.order = order
            self.after = after
            self.before = before
            self.filter = filter
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files {
    public enum Reply {}
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Request.ListQuery.Filter {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Request.ListQuery {
    public enum Filter: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case completed
        case failed
        case cancelled
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Reply.ListHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}
