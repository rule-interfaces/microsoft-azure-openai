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

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Checkpoints: Checkpoints.Interface, Sendable {
        public protocol Interface {
            var copy: MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy { get }
            func list(
                fineTuningJobId: String,
                _ query: MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Request.ListQuery
            ) async throws(Microsoft.Azure.OpenAI.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Reply.ListHeaders, Microsoft.Azure.OpenAI.ListFineTuningJobCheckpointsResponse>
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "fine_tuning/jobs"
        \.fineTuningJobId
        "checkpoints"
        HTTP.Query.form(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Reply.ListHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.ListFineTuningJobCheckpointsResponse.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Microsoft.Azure.OpenAI.ListFineTuningJobCheckpointsResponse.coder)
            ),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Request {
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

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints {
    public enum Reply {}
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Reply.ListHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}
