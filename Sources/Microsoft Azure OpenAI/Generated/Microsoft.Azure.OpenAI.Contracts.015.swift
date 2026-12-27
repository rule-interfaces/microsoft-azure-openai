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
public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension MicrosoftAzureOpenAIContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            var content: MicrosoftAzureOpenAIContracts.API.Files.Content { get }
            func list(
                _ query: MicrosoftAzureOpenAIContracts.API.Files.Request.ListQuery
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Files.Reply.ListHeaders, Microsoft.Azure.OpenAI.ListFilesResponse>
            func create(
                _ request: MicrosoftAzureOpenAIContracts.API.Files.Request.Create
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Files.Reply.CreateHeaders, MicrosoftAzureOpenAIContracts.API.Files.Reply.Create>
            func get(
                fileId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Files.Reply.GetHeaders, MicrosoftAzureOpenAIContracts.API.Files.Reply.Get>
            func delete(
                fileId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Files.Reply.DeleteHeaders, Microsoft.Azure.OpenAI.DeleteFileResponse>
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.Files.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "files"
        HTTP.Query.form(MicrosoftAzureOpenAIContracts.API.Files.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Files.Reply.ListHeaders>, HTTP.Reply.JSON<Microsoft.Azure.OpenAI.ListFilesResponse.Codec>>,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Files.Reply.ListHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.ListFilesResponse.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "files"
        HTTP.Body.multipart(MicrosoftAzureOpenAIContracts.API.Files.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Files.Reply.CreateHeaders>,
                HTTP.Reply.JSON<MicrosoftAzureOpenAIContracts.API.Files.Reply.Create.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Files.Reply.CreateHeaders.self), HTTP.Reply.JSON(MicrosoftAzureOpenAIContracts.API.Files.Reply.Create.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "files"
        \.fileId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Files.Reply.GetHeaders>,
                HTTP.Reply.JSON<MicrosoftAzureOpenAIContracts.API.Files.Reply.Get.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Files.Reply.GetHeaders.self), HTTP.Reply.JSON(MicrosoftAzureOpenAIContracts.API.Files.Reply.Get.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "files"
        \.fileId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Files.Reply.DeleteHeaders>, HTTP.Reply.JSON<Microsoft.Azure.OpenAI.DeleteFileResponse.Codec>>,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Files.Reply.DeleteHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.DeleteFileResponse.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var purpose: String?
        public var limit: Int64?
        public var order: MicrosoftAzureOpenAIContracts.API.Files.Request.ListQuery.Order?
        public var after: String?

        public init(purpose: String? = nil, limit: Int64? = nil, order: MicrosoftAzureOpenAIContracts.API.Files.Request.ListQuery.Order? = nil, after: String? = nil) {
            self.purpose = purpose
            self.limit = limit
            self.order = order
            self.after = after
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var purpose: MicrosoftAzureOpenAIContracts.API.Files.Request.Create.Values.Purpose
        public var expiresAfter: MicrosoftAzureOpenAIContracts.API.Files.Request.Create.Values.ExpiresAfter?

        public init(
            file: HTTP.Body.Multipart.File,
            purpose: MicrosoftAzureOpenAIContracts.API.Files.Request.Create.Values.Purpose,
            expiresAfter: MicrosoftAzureOpenAIContracts.API.Files.Request.Create.Values.ExpiresAfter? = nil
        ) {
            self.file = file
            self.purpose = purpose
            self.expiresAfter = expiresAfter
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files {
    public enum Reply {}
}

extension MicrosoftAzureOpenAIContracts.API.Files.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var bytes: Int64
        public var createdAt: Int64
        public var filename: String
        public let object: MicrosoftAzureOpenAIContracts.API.Files.Reply.Create.Object
        public var purpose: MicrosoftAzureOpenAIContracts.API.Files.Reply.Create.Purpose
        public var status: MicrosoftAzureOpenAIContracts.API.Files.Reply.Create.Status
        public var expiresAt: Int64?
        public var statusDetails: String?

        public init(
            id: String,
            bytes: Int64,
            createdAt: Int64,
            filename: String,
            purpose: MicrosoftAzureOpenAIContracts.API.Files.Reply.Create.Purpose,
            status: MicrosoftAzureOpenAIContracts.API.Files.Reply.Create.Status,
            expiresAt: Int64? = nil,
            statusDetails: String? = nil
        ) {
            self.id = id
            self.bytes = bytes
            self.createdAt = createdAt
            self.filename = filename
            self.purpose = purpose
            self.status = status
            self.expiresAt = expiresAt
            self.statusDetails = statusDetails
            self.object = .file
        }

        private init(
            id: String,
            bytes: Int64,
            createdAt: Int64,
            filename: String,
            object: MicrosoftAzureOpenAIContracts.API.Files.Reply.Create.Object,
            purpose: MicrosoftAzureOpenAIContracts.API.Files.Reply.Create.Purpose,
            status: MicrosoftAzureOpenAIContracts.API.Files.Reply.Create.Status,
            expiresAt: Int64?,
            statusDetails: String?
        ) {
            self.id = id
            self.bytes = bytes
            self.createdAt = createdAt
            self.filename = filename
            self.object = object
            self.purpose = purpose
            self.status = status
            self.expiresAt = expiresAt
            self.statusDetails = statusDetails
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var bytes: Int64
        public var createdAt: Int64
        public var filename: String
        public let object: MicrosoftAzureOpenAIContracts.API.Files.Reply.Get.Object
        public var purpose: MicrosoftAzureOpenAIContracts.API.Files.Reply.Get.Purpose
        public var status: MicrosoftAzureOpenAIContracts.API.Files.Reply.Get.Status
        public var expiresAt: Int64?
        public var statusDetails: String?

        public init(
            id: String,
            bytes: Int64,
            createdAt: Int64,
            filename: String,
            purpose: MicrosoftAzureOpenAIContracts.API.Files.Reply.Get.Purpose,
            status: MicrosoftAzureOpenAIContracts.API.Files.Reply.Get.Status,
            expiresAt: Int64? = nil,
            statusDetails: String? = nil
        ) {
            self.id = id
            self.bytes = bytes
            self.createdAt = createdAt
            self.filename = filename
            self.purpose = purpose
            self.status = status
            self.expiresAt = expiresAt
            self.statusDetails = statusDetails
            self.object = .file
        }

        private init(
            id: String,
            bytes: Int64,
            createdAt: Int64,
            filename: String,
            object: MicrosoftAzureOpenAIContracts.API.Files.Reply.Get.Object,
            purpose: MicrosoftAzureOpenAIContracts.API.Files.Reply.Get.Purpose,
            status: MicrosoftAzureOpenAIContracts.API.Files.Reply.Get.Status,
            expiresAt: Int64?,
            statusDetails: String?
        ) {
            self.id = id
            self.bytes = bytes
            self.createdAt = createdAt
            self.filename = filename
            self.object = object
            self.purpose = purpose
            self.status = status
            self.expiresAt = expiresAt
            self.statusDetails = statusDetails
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Reply.ListHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Request.Create.Values.ExpiresAfter.Anchor {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Request.Create.Values.ExpiresAfter {
    public enum Anchor: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Request.Create.Values.Purpose {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Request.Create.Values {
    @Form(keys: .snake, arrays: .repeated)
    public struct ExpiresAfter: Hashable, Sendable, Form.Coded {
        public var seconds: Int32
        public let anchor: MicrosoftAzureOpenAIContracts.API.Files.Request.Create.Values.ExpiresAfter.Anchor

        public init(seconds: Int32) {
            self.seconds = seconds
            self.anchor = .createdAt
        }

        private init(seconds: Int32, anchor: MicrosoftAzureOpenAIContracts.API.Files.Request.Create.Values.ExpiresAfter.Anchor) {
            self.seconds = seconds
            self.anchor = anchor
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Request.Create.Values {
    public enum Purpose: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case assistants
        case batch
        case fineTune = "fine-tune"
        case evals
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, purpose: values.purpose, expiresAfter: values.expiresAfter)
    }

    public var values: Values { .init(purpose: purpose, expiresAfter: expiresAfter) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var purpose: MicrosoftAzureOpenAIContracts.API.Files.Request.Create.Values.Purpose
        public var expiresAfter: MicrosoftAzureOpenAIContracts.API.Files.Request.Create.Values.ExpiresAfter?

        public init(purpose: MicrosoftAzureOpenAIContracts.API.Files.Request.Create.Values.Purpose, expiresAfter: MicrosoftAzureOpenAIContracts.API.Files.Request.Create.Values.ExpiresAfter? = nil) {
            self.purpose = purpose
            self.expiresAfter = expiresAfter
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Reply.CreateHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Reply.Create.Object {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Reply.Create.Purpose {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "assistants": .assistants
            case "assistants_output": .assistantsOutput
            case "batch": .batch
            case "batch_output": .batchOutput
            case "fine-tune": .fineTune
            case "fine-tune-results": .fineTuneResults
            case "evals": .evals
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .assistants: "assistants"
        case .assistantsOutput: "assistants_output"
        case .batch: "batch"
        case .batchOutput: "batch_output"
        case .fineTune: "fine-tune"
        case .fineTuneResults: "fine-tune-results"
        case .evals: "evals"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Reply.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "uploaded": .uploaded
            case "pending": .pending
            case "running": .running
            case "processed": .processed
            case "error": .error
            case "deleting": .deleting
            case "deleted": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .uploaded: "uploaded"
        case .pending: "pending"
        case .running: "running"
        case .processed: "processed"
        case .error: "error"
        case .deleting: "deleting"
        case .deleted: "deleted"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Reply.Create {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Reply.Create {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case assistants
        case assistantsOutput
        case batch
        case batchOutput
        case fineTune
        case fineTuneResults
        case evals
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Reply.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case uploaded
        case pending
        case running
        case processed
        case error
        case deleting
        case deleted
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Reply.GetHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Reply.Get.Object {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Reply.Get.Purpose {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "assistants": .assistants
            case "assistants_output": .assistantsOutput
            case "batch": .batch
            case "batch_output": .batchOutput
            case "fine-tune": .fineTune
            case "fine-tune-results": .fineTuneResults
            case "evals": .evals
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .assistants: "assistants"
        case .assistantsOutput: "assistants_output"
        case .batch: "batch"
        case .batchOutput: "batch_output"
        case .fineTune: "fine-tune"
        case .fineTuneResults: "fine-tune-results"
        case .evals: "evals"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Reply.Get.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "uploaded": .uploaded
            case "pending": .pending
            case "running": .running
            case "processed": .processed
            case "error": .error
            case "deleting": .deleting
            case "deleted": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .uploaded: "uploaded"
        case .pending: "pending"
        case .running: "running"
        case .processed: "processed"
        case .error: "error"
        case .deleting: "deleting"
        case .deleted: "deleted"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Reply.Get {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Reply.Get {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case assistants
        case assistantsOutput
        case batch
        case batchOutput
        case fineTune
        case fineTuneResults
        case evals
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case uploaded
        case pending
        case running
        case processed
        case error
        case deleting
        case deleted
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Reply.DeleteHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Files.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}
