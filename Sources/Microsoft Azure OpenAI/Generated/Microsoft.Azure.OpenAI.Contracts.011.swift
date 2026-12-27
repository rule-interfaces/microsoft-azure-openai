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

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OutputItems: OutputItems.Interface, Sendable {
        public protocol Interface {
            func list(
                evalId: String,
                runId: String,
                _ query: MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Request.ListQuery
            ) async throws(Microsoft.Azure.OpenAI.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Reply.ListHeaders, Microsoft.Azure.OpenAI.EvalRunOutputItemList>
            func get(
                evalId: String,
                runId: String,
                outputItemId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Reply.GetHeaders, Microsoft.Azure.OpenAI.EvalRunOutputItem>
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "evals"
        \.evalId
        "runs"
        \.runId
        "output_items"
        HTTP.Query.form(MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Reply.ListHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.EvalRunOutputItemList.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Reply.ListHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.EvalRunOutputItemList.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "evals"
        \.evalId
        "runs"
        \.runId
        "output_items"
        \.outputItemId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Reply.GetHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.EvalRunOutputItem.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Reply.GetHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.EvalRunOutputItem.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int32?
        public var status: MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Request.ListQuery.Status?
        public var order: MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Request.ListQuery.Order?

        public init(
            after: String? = nil,
            limit: Int32? = nil,
            status: MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Request.ListQuery.Status? = nil,
            order: MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Request.ListQuery.Order? = nil
        ) {
            self.after = after
            self.limit = limit
            self.status = status
            self.order = order
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems {
    public enum Reply {}
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fail
        case pass
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Reply.ListHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Reply.GetHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}
