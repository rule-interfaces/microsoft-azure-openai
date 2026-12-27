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

extension MicrosoftAzureOpenAIContracts.API.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func list(
                conversationId: String,
                _ query: MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.ListQuery
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.ListHeaders, Microsoft.Azure.OpenAI.ConversationItemList>
            func create(
                conversationId: String,
                _ query: MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.CreateQuery,
                _ request: MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.Create
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.CreateHeaders, Microsoft.Azure.OpenAI.ConversationItemList>
            func get(
                conversationId: String,
                itemId: String,
                _ query: MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.GetQuery
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.GetHeaders, Microsoft.Azure.OpenAI.ConversationItem>
            func delete(
                conversationId: String,
                itemId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.DeleteHeaders, Microsoft.Azure.OpenAI.ConversationResource>
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Conversations.Items: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.Conversations.Items.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "conversations"
        \.conversationId
        "items"
        HTTP.Query.form(MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.ListHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.ConversationItemList.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.ListHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.ConversationItemList.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Conversations.Items.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "conversations"
        \.conversationId
        "items"
        HTTP.Query.form(MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.CreateQuery.self)
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.ConversationItemList.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.CreateHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.ConversationItemList.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Conversations.Items.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "conversations"
        \.conversationId
        "items"
        \.itemId
        HTTP.Query.form(MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.GetHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.ConversationItem.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.GetHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.ConversationItem.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Conversations.Items.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "conversations"
        \.conversationId
        "items"
        \.itemId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.ConversationResource.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.DeleteHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.ConversationResource.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Conversations.Items {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var order: MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.ListQuery.Order?
        public var after: String?
        public var include: Microsoft.Azure.OpenAI.Joined<String>?

        public init(
            limit: Int32? = nil,
            order: MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.ListQuery.Order? = nil,
            after: String? = nil,
            include: Microsoft.Azure.OpenAI.Joined<String>? = nil
        ) {
            self.limit = limit
            self.order = order
            self.after = after
            self.include = include
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var include: Microsoft.Azure.OpenAI.Joined<String>?

        public init(include: Microsoft.Azure.OpenAI.Joined<String>? = nil) {
            self.include = include
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var items: [Microsoft.Azure.OpenAI.InputItem]

        public init(items: [Microsoft.Azure.OpenAI.InputItem]) {
            self.items = items
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var include: Microsoft.Azure.OpenAI.Joined<String>?

        public init(include: Microsoft.Azure.OpenAI.Joined<String>? = nil) {
            self.include = include
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Conversations.Items {
    public enum Reply {}
}

extension MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.ListHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.CreateHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.GetHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.DeleteHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}
