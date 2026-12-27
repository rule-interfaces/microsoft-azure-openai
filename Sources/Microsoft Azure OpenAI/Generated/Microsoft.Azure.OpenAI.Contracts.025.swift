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

extension MicrosoftAzureOpenAIContracts.API.FineTuning {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            var checkpoints: MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints { get }
            var events: MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Events { get }
            func list(
                _ query: MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Request.ListQuery
            ) async throws(Microsoft.Azure.OpenAI.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.ListHeaders, Microsoft.Azure.OpenAI.ListPaginatedFineTuningJobsResponse>
            func create(
                _ request: MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Request.Create
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.CreateHeaders, Microsoft.Azure.OpenAI.FineTuningJob>
            func get(
                fineTuningJobId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.GetHeaders, Microsoft.Azure.OpenAI.FineTuningJob>
            func cancel(
                fineTuningJobId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.CancelHeaders, Microsoft.Azure.OpenAI.FineTuningJob>
            func pause(
                fineTuningJobId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.PauseHeaders, Microsoft.Azure.OpenAI.FineTuningJob>
            func resume(
                fineTuningJobId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.ResumeHeaders, Microsoft.Azure.OpenAI.FineTuningJob>
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "fine_tuning/jobs"
        HTTP.Query.form(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.ListHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.ListPaginatedFineTuningJobsResponse.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Microsoft.Azure.OpenAI.ListPaginatedFineTuningJobsResponse.coder)
            ),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "fine_tuning/jobs"
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.FineTuningJob.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.CreateHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.FineTuningJob.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "fine_tuning/jobs"
        \.fineTuningJobId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.GetHeaders>, HTTP.Reply.JSON<Microsoft.Azure.OpenAI.FineTuningJob.Codec>>,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.GetHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.FineTuningJob.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "fine_tuning/jobs"
        \.fineTuningJobId
        "cancel"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.CancelHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.FineTuningJob.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.CancelHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.FineTuningJob.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Pause: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "fine_tuning/jobs"
        \.fineTuningJobId
        "pause"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.PauseHeaders>, HTTP.Reply.JSON<Microsoft.Azure.OpenAI.FineTuningJob.Codec>>,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.PauseHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.FineTuningJob.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Resume: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "fine_tuning/jobs"
        \.fineTuningJobId
        "resume"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.ResumeHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.FineTuningJob.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.ResumeHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.FineTuningJob.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Request {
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

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Request.Create.Model
        public var trainingFile: String
        public var hyperparameters: Microsoft.Azure.OpenAI.CreateFineTuningJobRequestHyperparameters?
        public var suffix: String?
        public var validationFile: String?
        public var integrations: [Microsoft.Azure.OpenAI.CreateFineTuningJobRequestIntegrations]?
        public var seed: Int64?
        public var method: Microsoft.Azure.OpenAI.FineTuneMethod?
        public var metadata: JSON?

        public init(
            model: MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Request.Create.Model,
            trainingFile: String,
            hyperparameters: Microsoft.Azure.OpenAI.CreateFineTuningJobRequestHyperparameters? = nil,
            suffix: String? = nil,
            validationFile: String? = nil,
            integrations: [Microsoft.Azure.OpenAI.CreateFineTuningJobRequestIntegrations]? = nil,
            seed: Int64? = nil,
            method: Microsoft.Azure.OpenAI.FineTuneMethod? = nil,
            metadata: JSON? = nil
        ) {
            self.model = model
            self.trainingFile = trainingFile
            self.hyperparameters = hyperparameters
            self.suffix = suffix
            self.validationFile = validationFile
            self.integrations = integrations
            self.seed = seed
            self.method = method
            self.metadata = metadata
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs {
    public enum Reply {}
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply {
    public struct CancelHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply {
    public struct PauseHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply {
    public struct ResumeHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.ListHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Request.Create.Model.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "babbage-002": .babbage002
            case "davinci-002": .davinci002
            case "gpt-3.5-turbo": .gpt35Turbo
            case "gpt-4o-mini": .gpt4OMini
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .babbage002: "babbage-002"
        case .davinci002: "davinci-002"
        case .gpt35Turbo: "gpt-3.5-turbo"
        case .gpt4OMini: "gpt-4o-mini"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Request.Create.Model {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("babbage-002"), .string("davinci-002"), .string("gpt-3.5-turbo"), .string("gpt-4o-mini")].contains(json) {
                    return .choice(try MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Request.Create.Model.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Request.Create.Model.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Request.Create.Model {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case babbage002
        case davinci002
        case gpt35Turbo
        case gpt4OMini
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Request.Create {
    public enum Model: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Request.Create.Model.Choice)
        case other(JSON)
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.CreateHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.GetHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.CancelHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.CancelHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.PauseHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.PauseHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.ResumeHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.ResumeHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}
