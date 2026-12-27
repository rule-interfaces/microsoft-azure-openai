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

extension MicrosoftAzureOpenAIContracts.API.Threads {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            func list(
                threadId: String,
                _ query: MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.ListQuery
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.ListHeaders, Microsoft.Azure.OpenAI.ListMessagesResponse>
            func create(
                threadId: String,
                _ request: MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Create
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.CreateHeaders, Microsoft.Azure.OpenAI.MessageObject>
            func get(
                threadId: String,
                messageId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.GetHeaders, Microsoft.Azure.OpenAI.MessageObject>
            func update(
                threadId: String,
                messageId: String,
                _ request: MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Update
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.UpdateHeaders, Microsoft.Azure.OpenAI.MessageObject>
            func delete(
                threadId: String,
                messageId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.DeleteHeaders, Microsoft.Azure.OpenAI.DeleteMessageResponse>
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "threads"
        \.threadId
        "messages"
        HTTP.Query.form(MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.ListHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.ListMessagesResponse.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.ListHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.ListMessagesResponse.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "threads"
        \.threadId
        "messages"
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.MessageObject.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.CreateHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.MessageObject.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "threads"
        \.threadId
        "messages"
        \.messageId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.GetHeaders>, HTTP.Reply.JSON<Microsoft.Azure.OpenAI.MessageObject.Codec>>,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.GetHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.MessageObject.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "threads"
        \.threadId
        "messages"
        \.messageId
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.MessageObject.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.UpdateHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.MessageObject.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "threads"
        \.threadId
        "messages"
        \.messageId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.DeleteMessageResponse.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.DeleteHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.DeleteMessageResponse.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.ListQuery.Order?
        public var after: String?
        public var before: String?
        public var runId: String?

        public init(limit: Int64? = nil, order: MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.ListQuery.Order? = nil, after: String? = nil, before: String? = nil, runId: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
            self.before = before
            self.runId = runId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var role: MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Create.Role
        public var content: MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Create.Content
        public var attachments: [Microsoft.Azure.OpenAI.CreateMessageRequestAttachments]?
        public var metadata: JSON?

        public init(
            role: MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Create.Role,
            content: MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Create.Content,
            attachments: [Microsoft.Azure.OpenAI.CreateMessageRequestAttachments]? = nil,
            metadata: JSON? = nil
        ) {
            self.role = role
            self.content = content
            self.attachments = attachments
            self.metadata = metadata
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var metadata: JSON?

        public init(metadata: JSON? = nil) {
            self.metadata = metadata
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages {
    public enum Reply {}
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.ListHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Create.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "assistant": .assistant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .assistant: "assistant"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Create.Content.List {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("image_file") { return .messageContentImageFileObject(try Microsoft.Azure.OpenAI.MessageContentImageFileObject.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_url") { return .messageContentImageUrlObject(try Microsoft.Azure.OpenAI.MessageContentImageUrlObject.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .messageRequestContentTextObject(try Microsoft.Azure.OpenAI.MessageRequestContentTextObject.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .messageContentImageFileObject(let value): try Microsoft.Azure.OpenAI.MessageContentImageFileObject.coder.json(value)
                case .messageContentImageUrlObject(let value): try Microsoft.Azure.OpenAI.MessageContentImageUrlObject.coder.json(value)
                case .messageRequestContentTextObject(let value): try Microsoft.Azure.OpenAI.MessageRequestContentTextObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Create.Content {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Create.Content.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Create.Content.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Create.Content {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case messageContentImageFileObject(Microsoft.Azure.OpenAI.MessageContentImageFileObject)
        indirect case messageContentImageUrlObject(Microsoft.Azure.OpenAI.MessageContentImageUrlObject)
        indirect case messageRequestContentTextObject(Microsoft.Azure.OpenAI.MessageRequestContentTextObject)
        case other(JSON)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Create {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case assistant
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Create {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Create.Content.List])
        case other(JSON)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.CreateHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.GetHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.UpdateHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.DeleteHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}
