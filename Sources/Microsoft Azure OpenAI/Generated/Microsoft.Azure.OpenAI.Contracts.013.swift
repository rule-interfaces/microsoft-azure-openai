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
    public struct Evals: Evals.Interface, Sendable {
        public protocol Interface {
            var runs: MicrosoftAzureOpenAIContracts.API.Evals.Runs { get }
            func list(
                _ query: MicrosoftAzureOpenAIContracts.API.Evals.Request.ListQuery
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Evals.Reply.ListHeaders, Microsoft.Azure.OpenAI.EvalList>
            func create(
                _ request: MicrosoftAzureOpenAIContracts.API.Evals.Request.Create
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Evals.Reply.CreateHeaders, Microsoft.Azure.OpenAI.Eval>
            func get(evalId: String) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Evals.Reply.GetHeaders, Microsoft.Azure.OpenAI.Eval>
            func update(
                evalId: String,
                _ request: MicrosoftAzureOpenAIContracts.API.Evals.Request.Update
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Evals.Reply.UpdateHeaders, Microsoft.Azure.OpenAI.Eval>
            func delete(
                evalId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Evals.Reply.DeleteHeaders, MicrosoftAzureOpenAIContracts.API.Evals.Reply.Delete>
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.Evals.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "evals"
        HTTP.Query.form(MicrosoftAzureOpenAIContracts.API.Evals.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Evals.Reply.ListHeaders>, HTTP.Reply.JSON<Microsoft.Azure.OpenAI.EvalList.Codec>>,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Evals.Reply.ListHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.EvalList.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "evals"
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.Evals.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Evals.Reply.CreateHeaders>, HTTP.Reply.JSON<Microsoft.Azure.OpenAI.Eval.Codec>>,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Evals.Reply.CreateHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.Eval.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "evals"
        \.evalId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Evals.Reply.GetHeaders>, HTTP.Reply.JSON<Microsoft.Azure.OpenAI.Eval.Codec>>,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Evals.Reply.GetHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.Eval.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "evals"
        \.evalId
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.Evals.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Evals.Reply.UpdateHeaders>, HTTP.Reply.JSON<Microsoft.Azure.OpenAI.Eval.Codec>>,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Evals.Reply.UpdateHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.Eval.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "evals"
        \.evalId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Evals.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<MicrosoftAzureOpenAIContracts.API.Evals.Reply.Delete.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Evals.Reply.DeleteHeaders.self), HTTP.Reply.JSON(MicrosoftAzureOpenAIContracts.API.Evals.Reply.Delete.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int32?
        public var order: MicrosoftAzureOpenAIContracts.API.Evals.Request.ListQuery.Order?
        public var orderBy: MicrosoftAzureOpenAIContracts.API.Evals.Request.ListQuery.OrderBy?

        public init(
            after: String? = nil,
            limit: Int32? = nil,
            order: MicrosoftAzureOpenAIContracts.API.Evals.Request.ListQuery.Order? = nil,
            orderBy: MicrosoftAzureOpenAIContracts.API.Evals.Request.ListQuery.OrderBy? = nil
        ) {
            self.after = after
            self.limit = limit
            self.order = order
            self.orderBy = orderBy
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("statusCode")
        public var statusCode: Double
        public var dataSourceConfig: MicrosoftAzureOpenAIContracts.API.Evals.Request.Create.DataSourceConfig
        public var testingCriteria: [MicrosoftAzureOpenAIContracts.API.Evals.Request.Create.TestingCriteria]
        public var name: String?
        public var metadata: JSON?

        public init(
            statusCode: Double,
            dataSourceConfig: MicrosoftAzureOpenAIContracts.API.Evals.Request.Create.DataSourceConfig,
            testingCriteria: [MicrosoftAzureOpenAIContracts.API.Evals.Request.Create.TestingCriteria],
            name: String? = nil,
            metadata: JSON? = nil
        ) {
            self.statusCode = statusCode
            self.dataSourceConfig = dataSourceConfig
            self.testingCriteria = testingCriteria
            self.name = name
            self.metadata = metadata
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var metadata: JSON?

        public init(name: String? = nil, metadata: JSON? = nil) {
            self.name = name
            self.metadata = metadata
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals {
    public enum Reply {}
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public let object: MicrosoftAzureOpenAIContracts.API.Evals.Reply.Delete.Object
        public var deleted: Bool
        public var evalId: String

        public init(deleted: Bool, evalId: String) {
            self.deleted = deleted
            self.evalId = evalId
            self.object = .evalDeleted
        }

        private init(object: MicrosoftAzureOpenAIContracts.API.Evals.Reply.Delete.Object, deleted: Bool, evalId: String) {
            self.object = object
            self.deleted = deleted
            self.evalId = evalId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Reply.ListHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Request.Create.DataSourceConfig {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("custom") { return .createEvalCustomDataSourceConfig(try Microsoft.Azure.OpenAI.CreateEvalCustomDataSourceConfig.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("logs") { return .createEvalLogsDataSourceConfig(try Microsoft.Azure.OpenAI.CreateEvalLogsDataSourceConfig.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("stored_completions") {
                    return .createEvalStoredCompletionsDataSourceConfig(try Microsoft.Azure.OpenAI.CreateEvalStoredCompletionsDataSourceConfig.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createEvalCustomDataSourceConfig(let value): try Microsoft.Azure.OpenAI.CreateEvalCustomDataSourceConfig.coder.json(value)
                case .createEvalLogsDataSourceConfig(let value): try Microsoft.Azure.OpenAI.CreateEvalLogsDataSourceConfig.coder.json(value)
                case .createEvalStoredCompletionsDataSourceConfig(let value): try Microsoft.Azure.OpenAI.CreateEvalStoredCompletionsDataSourceConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Request.Create.TestingCriteria {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("label_model") { return .createEvalLabelModelGrader(try Microsoft.Azure.OpenAI.CreateEvalLabelModelGrader.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text_similarity") { return .evalGraderTextSimilarity(try Microsoft.Azure.OpenAI.EvalGraderTextSimilarity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("string_check") { return .evalGraderStringCheck(try Microsoft.Azure.OpenAI.EvalGraderStringCheck.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("score_model") { return .evalGraderScoreModel(try Microsoft.Azure.OpenAI.EvalGraderScoreModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("python") { return .evalGraderPython(try Microsoft.Azure.OpenAI.EvalGraderPython.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("endpoint") { return .evalGraderEndpoint(try Microsoft.Azure.OpenAI.EvalGraderEndpoint.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createEvalLabelModelGrader(let value): try Microsoft.Azure.OpenAI.CreateEvalLabelModelGrader.coder.json(value)
                case .evalGraderStringCheck(let value): try Microsoft.Azure.OpenAI.EvalGraderStringCheck.coder.json(value)
                case .evalGraderTextSimilarity(let value): try Microsoft.Azure.OpenAI.EvalGraderTextSimilarity.coder.json(value)
                case .evalGraderPython(let value): try Microsoft.Azure.OpenAI.EvalGraderPython.coder.json(value)
                case .evalGraderScoreModel(let value): try Microsoft.Azure.OpenAI.EvalGraderScoreModel.coder.json(value)
                case .evalGraderEndpoint(let value): try Microsoft.Azure.OpenAI.EvalGraderEndpoint.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Request.Create {
    public enum DataSourceConfig: Hashable, Sendable, JSON.Coded {
        indirect case createEvalCustomDataSourceConfig(Microsoft.Azure.OpenAI.CreateEvalCustomDataSourceConfig)
        indirect case createEvalLogsDataSourceConfig(Microsoft.Azure.OpenAI.CreateEvalLogsDataSourceConfig)
        indirect case createEvalStoredCompletionsDataSourceConfig(Microsoft.Azure.OpenAI.CreateEvalStoredCompletionsDataSourceConfig)
        case other(JSON)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Request.Create {
    public enum TestingCriteria: Hashable, Sendable, JSON.Coded {
        indirect case createEvalLabelModelGrader(Microsoft.Azure.OpenAI.CreateEvalLabelModelGrader)
        indirect case evalGraderStringCheck(Microsoft.Azure.OpenAI.EvalGraderStringCheck)
        indirect case evalGraderTextSimilarity(Microsoft.Azure.OpenAI.EvalGraderTextSimilarity)
        indirect case evalGraderPython(Microsoft.Azure.OpenAI.EvalGraderPython)
        indirect case evalGraderScoreModel(Microsoft.Azure.OpenAI.EvalGraderScoreModel)
        indirect case evalGraderEndpoint(Microsoft.Azure.OpenAI.EvalGraderEndpoint)
        case other(JSON)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Reply.CreateHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Reply.GetHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Reply.UpdateHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Reply.DeleteHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Reply.Delete.Object {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Reply.Delete {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case evalDeleted = "eval.deleted"
    }
}
