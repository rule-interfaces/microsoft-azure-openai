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

extension MicrosoftAzureOpenAIContracts.API.VectorStores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FileBatches: FileBatches.Interface, Sendable {
        public protocol Interface {
            var files: MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files { get }
            func create(
                vectorStoreId: String,
                _ request: MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Request.Create
            ) async throws(Microsoft.Azure.OpenAI.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply.CreateHeaders, Microsoft.Azure.OpenAI.VectorStoreFileBatchObject>
            func get(
                vectorStoreId: String,
                batchId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply.GetHeaders, Microsoft.Azure.OpenAI.VectorStoreFileBatchObject>
            func cancel(
                vectorStoreId: String,
                batchId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply.CancelHeaders, Microsoft.Azure.OpenAI.VectorStoreFileBatchObject>
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "vector_stores"
        \.vectorStoreId
        "file_batches"
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.VectorStoreFileBatchObject.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Microsoft.Azure.OpenAI.VectorStoreFileBatchObject.coder)
            ),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vector_stores"
        \.vectorStoreId
        "file_batches"
        \.batchId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply.GetHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.VectorStoreFileBatchObject.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Microsoft.Azure.OpenAI.VectorStoreFileBatchObject.coder)
            ),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "vector_stores"
        \.vectorStoreId
        "file_batches"
        \.batchId
        "cancel"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply.CancelHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.VectorStoreFileBatchObject.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply.CancelHeaders.self),
                HTTP.Reply.JSON(Microsoft.Azure.OpenAI.VectorStoreFileBatchObject.coder)
            ),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var fileIds: [String]?
        public var files: [Microsoft.Azure.OpenAI.CreateVectorStoreFileRequest]?
        public var chunkingStrategy: Microsoft.Azure.OpenAI.ChunkingStrategyRequestParam?
        public var attributes: JSON?

        public init(
            fileIds: [String]? = nil,
            files: [Microsoft.Azure.OpenAI.CreateVectorStoreFileRequest]? = nil,
            chunkingStrategy: Microsoft.Azure.OpenAI.ChunkingStrategyRequestParam? = nil,
            attributes: JSON? = nil
        ) {
            self.fileIds = fileIds
            self.files = files
            self.chunkingStrategy = chunkingStrategy
            self.attributes = attributes
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches {
    public enum Reply {}
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply {
    public struct CancelHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply.CreateHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply.GetHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply.CancelHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply.CancelHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}
