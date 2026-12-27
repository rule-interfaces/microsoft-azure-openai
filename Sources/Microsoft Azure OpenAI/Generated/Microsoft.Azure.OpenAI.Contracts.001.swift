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
    public struct Batches: Batches.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: MicrosoftAzureOpenAIContracts.API.Batches.Request.ListQuery
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Batches.Reply.ListHeaders, Microsoft.Azure.OpenAI.ListBatchesResponse>
            func create(
                _ request: MicrosoftAzureOpenAIContracts.API.Batches.Request.Create
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Batches.Reply.CreateHeaders, MicrosoftAzureOpenAIContracts.API.Batches.Reply.Create>
            func get(
                batchId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Batches.Reply.GetHeaders, MicrosoftAzureOpenAIContracts.API.Batches.Reply.Get>
            func cancel(
                batchId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Batches.Reply.CancelHeaders, MicrosoftAzureOpenAIContracts.API.Batches.Reply.Cancel>
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.Batches.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "batches"
        HTTP.Query.form(MicrosoftAzureOpenAIContracts.API.Batches.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Batches.Reply.ListHeaders>, HTTP.Reply.JSON<Microsoft.Azure.OpenAI.ListBatchesResponse.Codec>>,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Batches.Reply.ListHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.ListBatchesResponse.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "batches"
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.Batches.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Batches.Reply.CreateHeaders>,
                HTTP.Reply.JSON<MicrosoftAzureOpenAIContracts.API.Batches.Reply.Create.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Batches.Reply.CreateHeaders.self), HTTP.Reply.JSON(MicrosoftAzureOpenAIContracts.API.Batches.Reply.Create.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "batches"
        \.batchId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Batches.Reply.GetHeaders>,
                HTTP.Reply.JSON<MicrosoftAzureOpenAIContracts.API.Batches.Reply.Get.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Batches.Reply.GetHeaders.self), HTTP.Reply.JSON(MicrosoftAzureOpenAIContracts.API.Batches.Reply.Get.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "batches"
        \.batchId
        "cancel"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Batches.Reply.CancelHeaders>,
                HTTP.Reply.JSON<MicrosoftAzureOpenAIContracts.API.Batches.Reply.Cancel.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Batches.Reply.CancelHeaders.self), HTTP.Reply.JSON(MicrosoftAzureOpenAIContracts.API.Batches.Reply.Cancel.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int32?

        public init(after: String? = nil, limit: Int32? = nil) {
            self.after = after
            self.limit = limit
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var endpoint: MicrosoftAzureOpenAIContracts.API.Batches.Request.Create.Endpoint
        public let completionWindow: MicrosoftAzureOpenAIContracts.API.Batches.Request.Create.CompletionWindow
        public var inputFileId: String?

        public init(endpoint: MicrosoftAzureOpenAIContracts.API.Batches.Request.Create.Endpoint, inputFileId: String? = nil) {
            self.endpoint = endpoint
            self.inputFileId = inputFileId
            self.completionWindow = ._24H
        }

        private init(
            endpoint: MicrosoftAzureOpenAIContracts.API.Batches.Request.Create.Endpoint,
            completionWindow: MicrosoftAzureOpenAIContracts.API.Batches.Request.Create.CompletionWindow,
            inputFileId: String?
        ) {
            self.endpoint = endpoint
            self.completionWindow = completionWindow
            self.inputFileId = inputFileId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches {
    public enum Reply {}
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: MicrosoftAzureOpenAIContracts.API.Batches.Reply.Create.Object
        public var endpoint: String
        public var completionWindow: String
        public var status: MicrosoftAzureOpenAIContracts.API.Batches.Reply.Create.Status
        public var createdAt: Int64
        public var model: String?
        public var errors: Microsoft.Azure.OpenAI.BatchErrors?
        public var outputFileId: String?
        public var errorFileId: String?
        public var inProgressAt: Int64?
        public var expiresAt: Int64?
        public var finalizingAt: Int64?
        public var completedAt: Int64?
        public var failedAt: Int64?
        public var expiredAt: Int64?
        public var cancellingAt: Int64?
        public var cancelledAt: Int64?
        public var requestCounts: Microsoft.Azure.OpenAI.BatchRequestCounts?
        public var usage: Microsoft.Azure.OpenAI.BatchUsage?
        public var metadata: JSON?
        public var inputFileId: String?

        public init(
            id: String,
            endpoint: String,
            completionWindow: String,
            status: MicrosoftAzureOpenAIContracts.API.Batches.Reply.Create.Status,
            createdAt: Int64,
            model: String? = nil,
            errors: Microsoft.Azure.OpenAI.BatchErrors? = nil,
            outputFileId: String? = nil,
            errorFileId: String? = nil,
            inProgressAt: Int64? = nil,
            expiresAt: Int64? = nil,
            finalizingAt: Int64? = nil,
            completedAt: Int64? = nil,
            failedAt: Int64? = nil,
            expiredAt: Int64? = nil,
            cancellingAt: Int64? = nil,
            cancelledAt: Int64? = nil,
            requestCounts: Microsoft.Azure.OpenAI.BatchRequestCounts? = nil,
            usage: Microsoft.Azure.OpenAI.BatchUsage? = nil,
            metadata: JSON? = nil,
            inputFileId: String? = nil
        ) {
            self.id = id
            self.endpoint = endpoint
            self.completionWindow = completionWindow
            self.status = status
            self.createdAt = createdAt
            self.model = model
            self.errors = errors
            self.outputFileId = outputFileId
            self.errorFileId = errorFileId
            self.inProgressAt = inProgressAt
            self.expiresAt = expiresAt
            self.finalizingAt = finalizingAt
            self.completedAt = completedAt
            self.failedAt = failedAt
            self.expiredAt = expiredAt
            self.cancellingAt = cancellingAt
            self.cancelledAt = cancelledAt
            self.requestCounts = requestCounts
            self.usage = usage
            self.metadata = metadata
            self.inputFileId = inputFileId
            self.object = .batch
        }

        private init(
            id: String,
            object: MicrosoftAzureOpenAIContracts.API.Batches.Reply.Create.Object,
            endpoint: String,
            completionWindow: String,
            status: MicrosoftAzureOpenAIContracts.API.Batches.Reply.Create.Status,
            createdAt: Int64,
            model: String?,
            errors: Microsoft.Azure.OpenAI.BatchErrors?,
            outputFileId: String?,
            errorFileId: String?,
            inProgressAt: Int64?,
            expiresAt: Int64?,
            finalizingAt: Int64?,
            completedAt: Int64?,
            failedAt: Int64?,
            expiredAt: Int64?,
            cancellingAt: Int64?,
            cancelledAt: Int64?,
            requestCounts: Microsoft.Azure.OpenAI.BatchRequestCounts?,
            usage: Microsoft.Azure.OpenAI.BatchUsage?,
            metadata: JSON?,
            inputFileId: String?
        ) {
            self.id = id
            self.object = object
            self.endpoint = endpoint
            self.completionWindow = completionWindow
            self.status = status
            self.createdAt = createdAt
            self.model = model
            self.errors = errors
            self.outputFileId = outputFileId
            self.errorFileId = errorFileId
            self.inProgressAt = inProgressAt
            self.expiresAt = expiresAt
            self.finalizingAt = finalizingAt
            self.completedAt = completedAt
            self.failedAt = failedAt
            self.expiredAt = expiredAt
            self.cancellingAt = cancellingAt
            self.cancelledAt = cancelledAt
            self.requestCounts = requestCounts
            self.usage = usage
            self.metadata = metadata
            self.inputFileId = inputFileId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: MicrosoftAzureOpenAIContracts.API.Batches.Reply.Get.Object
        public var endpoint: String
        public var completionWindow: String
        public var status: MicrosoftAzureOpenAIContracts.API.Batches.Reply.Get.Status
        public var createdAt: Int64
        public var model: String?
        public var errors: Microsoft.Azure.OpenAI.BatchErrors?
        public var outputFileId: String?
        public var errorFileId: String?
        public var inProgressAt: Int64?
        public var expiresAt: Int64?
        public var finalizingAt: Int64?
        public var completedAt: Int64?
        public var failedAt: Int64?
        public var expiredAt: Int64?
        public var cancellingAt: Int64?
        public var cancelledAt: Int64?
        public var requestCounts: Microsoft.Azure.OpenAI.BatchRequestCounts?
        public var usage: Microsoft.Azure.OpenAI.BatchUsage?
        public var metadata: JSON?
        public var inputFileId: String?

        public init(
            id: String,
            endpoint: String,
            completionWindow: String,
            status: MicrosoftAzureOpenAIContracts.API.Batches.Reply.Get.Status,
            createdAt: Int64,
            model: String? = nil,
            errors: Microsoft.Azure.OpenAI.BatchErrors? = nil,
            outputFileId: String? = nil,
            errorFileId: String? = nil,
            inProgressAt: Int64? = nil,
            expiresAt: Int64? = nil,
            finalizingAt: Int64? = nil,
            completedAt: Int64? = nil,
            failedAt: Int64? = nil,
            expiredAt: Int64? = nil,
            cancellingAt: Int64? = nil,
            cancelledAt: Int64? = nil,
            requestCounts: Microsoft.Azure.OpenAI.BatchRequestCounts? = nil,
            usage: Microsoft.Azure.OpenAI.BatchUsage? = nil,
            metadata: JSON? = nil,
            inputFileId: String? = nil
        ) {
            self.id = id
            self.endpoint = endpoint
            self.completionWindow = completionWindow
            self.status = status
            self.createdAt = createdAt
            self.model = model
            self.errors = errors
            self.outputFileId = outputFileId
            self.errorFileId = errorFileId
            self.inProgressAt = inProgressAt
            self.expiresAt = expiresAt
            self.finalizingAt = finalizingAt
            self.completedAt = completedAt
            self.failedAt = failedAt
            self.expiredAt = expiredAt
            self.cancellingAt = cancellingAt
            self.cancelledAt = cancelledAt
            self.requestCounts = requestCounts
            self.usage = usage
            self.metadata = metadata
            self.inputFileId = inputFileId
            self.object = .batch
        }

        private init(
            id: String,
            object: MicrosoftAzureOpenAIContracts.API.Batches.Reply.Get.Object,
            endpoint: String,
            completionWindow: String,
            status: MicrosoftAzureOpenAIContracts.API.Batches.Reply.Get.Status,
            createdAt: Int64,
            model: String?,
            errors: Microsoft.Azure.OpenAI.BatchErrors?,
            outputFileId: String?,
            errorFileId: String?,
            inProgressAt: Int64?,
            expiresAt: Int64?,
            finalizingAt: Int64?,
            completedAt: Int64?,
            failedAt: Int64?,
            expiredAt: Int64?,
            cancellingAt: Int64?,
            cancelledAt: Int64?,
            requestCounts: Microsoft.Azure.OpenAI.BatchRequestCounts?,
            usage: Microsoft.Azure.OpenAI.BatchUsage?,
            metadata: JSON?,
            inputFileId: String?
        ) {
            self.id = id
            self.object = object
            self.endpoint = endpoint
            self.completionWindow = completionWindow
            self.status = status
            self.createdAt = createdAt
            self.model = model
            self.errors = errors
            self.outputFileId = outputFileId
            self.errorFileId = errorFileId
            self.inProgressAt = inProgressAt
            self.expiresAt = expiresAt
            self.finalizingAt = finalizingAt
            self.completedAt = completedAt
            self.failedAt = failedAt
            self.expiredAt = expiredAt
            self.cancellingAt = cancellingAt
            self.cancelledAt = cancelledAt
            self.requestCounts = requestCounts
            self.usage = usage
            self.metadata = metadata
            self.inputFileId = inputFileId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply {
    public struct CancelHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: MicrosoftAzureOpenAIContracts.API.Batches.Reply.Cancel.Object
        public var endpoint: String
        public var completionWindow: String
        public var status: MicrosoftAzureOpenAIContracts.API.Batches.Reply.Cancel.Status
        public var createdAt: Int64
        public var model: String?
        public var errors: Microsoft.Azure.OpenAI.BatchErrors?
        public var outputFileId: String?
        public var errorFileId: String?
        public var inProgressAt: Int64?
        public var expiresAt: Int64?
        public var finalizingAt: Int64?
        public var completedAt: Int64?
        public var failedAt: Int64?
        public var expiredAt: Int64?
        public var cancellingAt: Int64?
        public var cancelledAt: Int64?
        public var requestCounts: Microsoft.Azure.OpenAI.BatchRequestCounts?
        public var usage: Microsoft.Azure.OpenAI.BatchUsage?
        public var metadata: JSON?
        public var inputFileId: String?

        public init(
            id: String,
            endpoint: String,
            completionWindow: String,
            status: MicrosoftAzureOpenAIContracts.API.Batches.Reply.Cancel.Status,
            createdAt: Int64,
            model: String? = nil,
            errors: Microsoft.Azure.OpenAI.BatchErrors? = nil,
            outputFileId: String? = nil,
            errorFileId: String? = nil,
            inProgressAt: Int64? = nil,
            expiresAt: Int64? = nil,
            finalizingAt: Int64? = nil,
            completedAt: Int64? = nil,
            failedAt: Int64? = nil,
            expiredAt: Int64? = nil,
            cancellingAt: Int64? = nil,
            cancelledAt: Int64? = nil,
            requestCounts: Microsoft.Azure.OpenAI.BatchRequestCounts? = nil,
            usage: Microsoft.Azure.OpenAI.BatchUsage? = nil,
            metadata: JSON? = nil,
            inputFileId: String? = nil
        ) {
            self.id = id
            self.endpoint = endpoint
            self.completionWindow = completionWindow
            self.status = status
            self.createdAt = createdAt
            self.model = model
            self.errors = errors
            self.outputFileId = outputFileId
            self.errorFileId = errorFileId
            self.inProgressAt = inProgressAt
            self.expiresAt = expiresAt
            self.finalizingAt = finalizingAt
            self.completedAt = completedAt
            self.failedAt = failedAt
            self.expiredAt = expiredAt
            self.cancellingAt = cancellingAt
            self.cancelledAt = cancelledAt
            self.requestCounts = requestCounts
            self.usage = usage
            self.metadata = metadata
            self.inputFileId = inputFileId
            self.object = .batch
        }

        private init(
            id: String,
            object: MicrosoftAzureOpenAIContracts.API.Batches.Reply.Cancel.Object,
            endpoint: String,
            completionWindow: String,
            status: MicrosoftAzureOpenAIContracts.API.Batches.Reply.Cancel.Status,
            createdAt: Int64,
            model: String?,
            errors: Microsoft.Azure.OpenAI.BatchErrors?,
            outputFileId: String?,
            errorFileId: String?,
            inProgressAt: Int64?,
            expiresAt: Int64?,
            finalizingAt: Int64?,
            completedAt: Int64?,
            failedAt: Int64?,
            expiredAt: Int64?,
            cancellingAt: Int64?,
            cancelledAt: Int64?,
            requestCounts: Microsoft.Azure.OpenAI.BatchRequestCounts?,
            usage: Microsoft.Azure.OpenAI.BatchUsage?,
            metadata: JSON?,
            inputFileId: String?
        ) {
            self.id = id
            self.object = object
            self.endpoint = endpoint
            self.completionWindow = completionWindow
            self.status = status
            self.createdAt = createdAt
            self.model = model
            self.errors = errors
            self.outputFileId = outputFileId
            self.errorFileId = errorFileId
            self.inProgressAt = inProgressAt
            self.expiresAt = expiresAt
            self.finalizingAt = finalizingAt
            self.completedAt = completedAt
            self.failedAt = failedAt
            self.expiredAt = expiredAt
            self.cancellingAt = cancellingAt
            self.cancelledAt = cancelledAt
            self.requestCounts = requestCounts
            self.usage = usage
            self.metadata = metadata
            self.inputFileId = inputFileId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply.ListHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Request.Create.Endpoint {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "/v1/chat/completions": .v1ChatCompletions
            case "/v1/embeddings": .v1Embeddings
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .v1ChatCompletions: "/v1/chat/completions"
        case .v1Embeddings: "/v1/embeddings"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Request.Create.CompletionWindow {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Request.Create {
    public enum Endpoint: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case v1ChatCompletions
        case v1Embeddings
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Request.Create {
    public enum CompletionWindow: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _24H = "24h"
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply.CreateHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply.Create.Object {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "validating": .validating
            case "failed": .failed
            case "in_progress": .inProgress
            case "finalizing": .finalizing
            case "completed": .completed
            case "expired": .expired
            case "cancelling": .cancelling
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .validating: "validating"
        case .failed: "failed"
        case .inProgress: "in_progress"
        case .finalizing: "finalizing"
        case .completed: "completed"
        case .expired: "expired"
        case .cancelling: "cancelling"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply.Create {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case batch
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case validating
        case failed
        case inProgress
        case finalizing
        case completed
        case expired
        case cancelling
        case cancelled
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply.GetHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply.Get.Object {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply.Get.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "validating": .validating
            case "failed": .failed
            case "in_progress": .inProgress
            case "finalizing": .finalizing
            case "completed": .completed
            case "expired": .expired
            case "cancelling": .cancelling
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .validating: "validating"
        case .failed: "failed"
        case .inProgress: "in_progress"
        case .finalizing: "finalizing"
        case .completed: "completed"
        case .expired: "expired"
        case .cancelling: "cancelling"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply.Get {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case batch
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case validating
        case failed
        case inProgress
        case finalizing
        case completed
        case expired
        case cancelling
        case cancelled
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply.CancelHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply.CancelHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply.Cancel.Object {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply.Cancel.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "validating": .validating
            case "failed": .failed
            case "in_progress": .inProgress
            case "finalizing": .finalizing
            case "completed": .completed
            case "expired": .expired
            case "cancelling": .cancelling
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .validating: "validating"
        case .failed: "failed"
        case .inProgress: "in_progress"
        case .finalizing: "finalizing"
        case .completed: "completed"
        case .expired: "expired"
        case .cancelling: "cancelling"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply.Cancel {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case batch
    }
}

extension MicrosoftAzureOpenAIContracts.API.Batches.Reply.Cancel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case validating
        case failed
        case inProgress
        case finalizing
        case completed
        case expired
        case cancelling
        case cancelled
        case other(String)
    }
}
