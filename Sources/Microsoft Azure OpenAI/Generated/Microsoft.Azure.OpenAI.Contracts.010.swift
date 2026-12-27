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
    public struct Embeddings: Embeddings.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: MicrosoftAzureOpenAIContracts.API.Embeddings.Request.Create
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Embeddings.Reply.CreateHeaders, Microsoft.Azure.OpenAI.CreateEmbeddingResponse>
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Embeddings: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.Embeddings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "embeddings"
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.Embeddings.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Embeddings.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Microsoft.Azure.OpenAI.CreateEmbeddingResponse.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Embeddings.Reply.CreateHeaders.self), HTTP.Reply.JSON(Microsoft.Azure.OpenAI.CreateEmbeddingResponse.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Embeddings {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.Embeddings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var input: MicrosoftAzureOpenAIContracts.API.Embeddings.Request.Create.Input
        public var model: String
        public var encodingFormat: MicrosoftAzureOpenAIContracts.API.Embeddings.Request.Create.EncodingFormat?
        public var dimensions: Int64?
        public var user: String?

        public init(
            input: MicrosoftAzureOpenAIContracts.API.Embeddings.Request.Create.Input,
            model: String,
            encodingFormat: MicrosoftAzureOpenAIContracts.API.Embeddings.Request.Create.EncodingFormat? = nil,
            dimensions: Int64? = nil,
            user: String? = nil
        ) {
            self.input = input
            self.model = model
            self.encodingFormat = encodingFormat
            self.dimensions = dimensions
            self.user = user
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Embeddings {
    public enum Reply {}
}

extension MicrosoftAzureOpenAIContracts.API.Embeddings.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Embeddings.Request.Create.Input {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .textList(try JSON.Array(String.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .integerList(try JSON.Array(Int64.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .integerLists(try JSON.Array(JSON.Array(Int64.coder)).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .textList(let value): try JSON.Array(String.coder).json(value)
                case .integerList(let value): try JSON.Array(Int64.coder).json(value)
                case .integerLists(let value): try JSON.Array(JSON.Array(Int64.coder)).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Embeddings.Request.Create.EncodingFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "float": .float
            case "base64": .base64
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .float: "float"
        case .base64: "base64"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Embeddings.Request.Create {
    public enum Input: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case textList([String])
        indirect case integerList([Int64])
        indirect case integerLists([[Int64]])
        case other(JSON)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Embeddings.Request.Create {
    public enum EncodingFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case float
        case base64
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Embeddings.Reply.CreateHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Embeddings.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}
