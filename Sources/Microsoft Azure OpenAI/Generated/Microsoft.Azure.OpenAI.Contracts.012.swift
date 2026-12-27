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

extension MicrosoftAzureOpenAIContracts.API.Evals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            var outputItems: MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems { get }
            func list(
                evalId: String,
                _ query: MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.ListQuery
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.ListHeaders, Microsoft.Azure.OpenAI.EvalRunList>
            func create(
                evalId: String,
                _ request: MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.Create
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.CreateHeaders, Microsoft.Azure.OpenAI.EvalRun>
            func get(
                evalId: String,
                runId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.GetHeaders, Microsoft.Azure.OpenAI.EvalRun>
            func cancel(
                evalId: String,
                runId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.CancelHeaders, Microsoft.Azure.OpenAI.EvalRun>
            func delete(
                evalId: String,
                runId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.DeleteHeaders, MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.Delete>
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "evals"
        \.evalId
        "runs"
        HTTP.Query.form(MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.ListHeaders>, HTTP.Reply.JSON<Microsoft.Azure.OpenAI.EvalRunList.Codec>>,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.ListHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.EvalRunList.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "evals"
        \.evalId
        "runs"
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.CreateHeaders>, HTTP.Reply.JSON<Microsoft.Azure.OpenAI.EvalRun.Codec>>,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.CreateHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.EvalRun.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "evals"
        \.evalId
        "runs"
        \.runId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.GetHeaders>, HTTP.Reply.JSON<Microsoft.Azure.OpenAI.EvalRun.Codec>>,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.GetHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.EvalRun.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "evals"
        \.evalId
        "runs"
        \.runId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.CancelHeaders>, HTTP.Reply.JSON<Microsoft.Azure.OpenAI.EvalRun.Codec>>,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.CancelHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.EvalRun.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "evals"
        \.evalId
        "runs"
        \.runId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.Delete.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.DeleteHeaders.self),
                HTTP.Reply.JSON(MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.Delete.coder)
            ),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int32?
        public var order: MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.ListQuery.Order?
        public var status: MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.ListQuery.Status?

        public init(
            after: String? = nil,
            limit: Int32? = nil,
            order: MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.ListQuery.Order? = nil,
            status: MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.ListQuery.Status? = nil
        ) {
            self.after = after
            self.limit = limit
            self.order = order
            self.status = status
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var dataSource: MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.Create.DataSource
        public var name: String?
        public var metadata: JSON?

        public init(dataSource: MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.Create.DataSource, name: String? = nil, metadata: JSON? = nil) {
            self.dataSource = dataSource
            self.name = name
            self.metadata = metadata
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs {
    public enum Reply {}
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply {
    public struct CancelHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public let object: MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.Delete.Object
        public var deleted: Bool
        public var evalRunId: String

        public init(deleted: Bool, evalRunId: String) {
            self.deleted = deleted
            self.evalRunId = evalRunId
            self.object = .evalRunDeleted
        }

        private init(object: MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.Delete.Object, deleted: Bool, evalRunId: String) {
            self.object = object
            self.deleted = deleted
            self.evalRunId = evalRunId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queued
        case inProgress = "in_progress"
        case completed
        case canceled
        case failed
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.ListHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.Create.DataSource {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("jsonl") { return .createEvalJsonlRunDataSource(try Microsoft.Azure.OpenAI.CreateEvalJsonlRunDataSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("completions") {
                    return .createEvalCompletionsRunDataSource(try Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSource.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("responses") {
                    return .createEvalResponsesRunDataSource(try Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSource.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createEvalJsonlRunDataSource(let value): try Microsoft.Azure.OpenAI.CreateEvalJsonlRunDataSource.coder.json(value)
                case .createEvalCompletionsRunDataSource(let value): try Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSource.coder.json(value)
                case .createEvalResponsesRunDataSource(let value): try Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.Create {
    public enum DataSource: Hashable, Sendable, JSON.Coded {
        indirect case createEvalJsonlRunDataSource(Microsoft.Azure.OpenAI.CreateEvalJsonlRunDataSource)
        indirect case createEvalCompletionsRunDataSource(Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSource)
        indirect case createEvalResponsesRunDataSource(Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSource)
        case other(JSON)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.CreateHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.GetHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.CancelHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.CancelHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.DeleteHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.Delete.Object {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.Delete {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case evalRunDeleted = "eval_run.deleted"
    }
}
