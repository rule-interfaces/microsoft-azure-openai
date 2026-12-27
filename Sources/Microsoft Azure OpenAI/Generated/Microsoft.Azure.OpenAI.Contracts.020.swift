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

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            func list(
                fineTunedModelCheckpoint: String,
                _ query: MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Request.ListQuery
            ) async throws(Microsoft.Azure.OpenAI.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply.ListHeaders, Microsoft.Azure.OpenAI.ListFineTuningCheckpointPermissionResponse>
            func create(
                fineTunedModelCheckpoint: String,
                _ request: MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Request.Create
            ) async throws(Microsoft.Azure.OpenAI.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply.CreateHeaders, Microsoft.Azure.OpenAI.ListFineTuningCheckpointPermissionResponse>
            func delete(
                fineTunedModelCheckpoint: String,
                permissionId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply.DeleteHeaders, Microsoft.Azure.OpenAI.DeleteFineTuningCheckpointPermissionResponse>
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "fine_tuning/checkpoints"
        \.fineTunedModelCheckpoint
        "permissions"
        HTTP.Query.form(MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply.ListHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.ListFineTuningCheckpointPermissionResponse.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Microsoft.Azure.OpenAI.ListFineTuningCheckpointPermissionResponse.coder)
            ),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "fine_tuning/checkpoints"
        \.fineTunedModelCheckpoint
        "permissions"
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.ListFineTuningCheckpointPermissionResponse.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Microsoft.Azure.OpenAI.ListFineTuningCheckpointPermissionResponse.coder)
            ),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "fine_tuning/checkpoints"
        \.fineTunedModelCheckpoint
        "permissions"
        \.permissionId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.DeleteFineTuningCheckpointPermissionResponse.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply.DeleteHeaders.self),
                HTTP.Reply.JSON(Microsoft.Azure.OpenAI.DeleteFineTuningCheckpointPermissionResponse.coder)
            ),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var projectId: String?
        public var after: String?
        public var limit: Int32?
        public var order: MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Request.ListQuery.Order?

        public init(projectId: String? = nil, after: String? = nil, limit: Int32? = nil, order: MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Request.ListQuery.Order? = nil) {
            self.projectId = projectId
            self.after = after
            self.limit = limit
            self.order = order
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var projectIds: [String]

        public init(projectIds: [String]) {
            self.projectIds = projectIds
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions {
    public enum Reply {}
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending
        case descending
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply.ListHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply.CreateHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply.DeleteHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}
