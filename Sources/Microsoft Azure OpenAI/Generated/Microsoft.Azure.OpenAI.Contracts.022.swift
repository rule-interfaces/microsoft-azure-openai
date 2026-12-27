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

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Copy: Copy.Interface, Sendable {
        public protocol Interface {
            func get(
                fineTuningJobId: String,
                fineTuningCheckpointId: String,
                _ headers: MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.GetHeaders
            ) async throws(Microsoft.Azure.OpenAI.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Reply.GetHeaders, Microsoft.Azure.OpenAI.CopyModelResponse>
            func create(
                fineTuningJobId: String,
                fineTuningCheckpointId: String,
                _ headers: MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.CreateHeaders,
                _ request: MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.Create
            ) async throws(Microsoft.Azure.OpenAI.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Reply.CreateHeaders, Microsoft.Azure.OpenAI.CopyModelResponse>
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "fine_tuning/jobs"
        \.fineTuningJobId
        "checkpoints"
        \.fineTuningCheckpointId
        "copy"
        HTTP.Header.record(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.GetHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Reply.GetHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.CopyModelResponse.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Microsoft.Azure.OpenAI.CopyModelResponse.coder)
            ),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "fine_tuning/jobs"
        \.fineTuningJobId
        "checkpoints"
        \.fineTuningCheckpointId
        "copy"
        HTTP.Header.record(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.CreateHeaders.self)
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.CopyModelResponse.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Microsoft.Azure.OpenAI.CopyModelResponse.coder)
            ),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {

        public init() {
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {

        public init() {
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("destinationResourceId")
        public var destinationResourceId: String
        public var region: String

        public init(destinationResourceId: String, region: String) {
            self.destinationResourceId = destinationResourceId
            self.region = region
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy {
    public enum Reply {}
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.GetHeaders.Values.AoaiCopyFtCheckpoints {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.GetHeaders.Values {
    public enum AoaiCopyFtCheckpoints: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case preview
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.GetHeaders {
    public static var names: [String] { ["aoai-copy-ft-checkpoints"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init()
    }

    public var values: Values { .init() }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("aoai-copy-ft-checkpoints")
        public let aoaiCopyFtCheckpoints: MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.GetHeaders.Values.AoaiCopyFtCheckpoints

        public init() {
            self.aoaiCopyFtCheckpoints = .preview
        }

        private init(aoaiCopyFtCheckpoints: MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.GetHeaders.Values.AoaiCopyFtCheckpoints) {
            self.aoaiCopyFtCheckpoints = aoaiCopyFtCheckpoints
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Reply.GetHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.CreateHeaders.Values.AoaiCopyFtCheckpoints {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.CreateHeaders.Values {
    public enum AoaiCopyFtCheckpoints: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case preview
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.CreateHeaders {
    public static var names: [String] { ["aoai-copy-ft-checkpoints"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init()
    }

    public var values: Values { .init() }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("aoai-copy-ft-checkpoints")
        public let aoaiCopyFtCheckpoints: MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.CreateHeaders.Values.AoaiCopyFtCheckpoints

        public init() {
            self.aoaiCopyFtCheckpoints = .preview
        }

        private init(aoaiCopyFtCheckpoints: MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.CreateHeaders.Values.AoaiCopyFtCheckpoints) {
            self.aoaiCopyFtCheckpoints = aoaiCopyFtCheckpoints
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Reply.CreateHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}
