public import Byte
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension MicrosoftAzureOpenAIContracts.API.Realtime {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Calls: Calls.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Create
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Reply.CreateHeaders, [Byte]>
            func accept(callId: String, _ request: MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept) async throws(Microsoft.Azure.OpenAI.Failure)
            func hangup(callId: String) async throws(Microsoft.Azure.OpenAI.Failure)
            func refer(callId: String, _ request: MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Refer) async throws(Microsoft.Azure.OpenAI.Failure)
            func reject(callId: String, _ request: MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Reject) async throws(Microsoft.Azure.OpenAI.Failure)
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "realtime/calls"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/sdp"))
        HTTP.Body.multipart(MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Reply.CreateHeaders>, HTTP.Reply.Octets>,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Reply.CreateHeaders.self), HTTP.Reply.Octets(type: "application", subtype: "sdp")),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Accept: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "realtime/calls"
        \.callId
        "accept"
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.self)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Hangup: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "realtime/calls"
        \.callId
        "hangup"
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Refer: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "realtime/calls"
        \.callId
        "refer"
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Refer.self)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Reject: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "realtime/calls"
        \.callId
        "reject"
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Reject.self)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var sdp: String
        public var session: Microsoft.Azure.OpenAI.Encoded<Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA>?

        public init(sdp: String, session: Microsoft.Azure.OpenAI.Encoded<Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA>? = nil) {
            self.sdp = sdp
            self.session = session
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Accept: Hashable, Sendable, JSON.Coded {
        public let type: MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.TypeValue
        public var outputModalities: [MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.OutputModalities]?
        public var model: String?
        public var instructions: String?
        public var audio: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGAAudio?
        public var include: [String]?
        public var tracing: MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.Tracing?
        public var tools: [MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.Tools]?
        public var toolChoice: MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.ToolChoice?
        public var parallelToolCalls: Bool?
        public var reasoning: Microsoft.Azure.OpenAI.RealtimeReasoning?
        public var maxOutputTokens: MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.MaxOutputTokens?
        public var truncation: Microsoft.Azure.OpenAI.RealtimeTruncation?
        public var prompt: Microsoft.Azure.OpenAI.Prompt?

        public init(
            outputModalities: [MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.OutputModalities]? = nil,
            model: String? = nil,
            instructions: String? = nil,
            audio: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGAAudio? = nil,
            include: [String]? = nil,
            tracing: MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.Tracing? = nil,
            tools: [MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.Tools]? = nil,
            toolChoice: MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.ToolChoice? = nil,
            parallelToolCalls: Bool? = nil,
            reasoning: Microsoft.Azure.OpenAI.RealtimeReasoning? = nil,
            maxOutputTokens: MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.MaxOutputTokens? = nil,
            truncation: Microsoft.Azure.OpenAI.RealtimeTruncation? = nil,
            prompt: Microsoft.Azure.OpenAI.Prompt? = nil
        ) {
            self.outputModalities = outputModalities
            self.model = model
            self.instructions = instructions
            self.audio = audio
            self.include = include
            self.tracing = tracing
            self.tools = tools
            self.toolChoice = toolChoice
            self.parallelToolCalls = parallelToolCalls
            self.reasoning = reasoning
            self.maxOutputTokens = maxOutputTokens
            self.truncation = truncation
            self.prompt = prompt
            self.type = .realtime
        }

        private init(
            type: MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.TypeValue,
            outputModalities: [MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.OutputModalities]?,
            model: String?,
            instructions: String?,
            audio: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGAAudio?,
            include: [String]?,
            tracing: MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.Tracing?,
            tools: [MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.Tools]?,
            toolChoice: MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.ToolChoice?,
            parallelToolCalls: Bool?,
            reasoning: Microsoft.Azure.OpenAI.RealtimeReasoning?,
            maxOutputTokens: MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.MaxOutputTokens?,
            truncation: Microsoft.Azure.OpenAI.RealtimeTruncation?,
            prompt: Microsoft.Azure.OpenAI.Prompt?
        ) {
            self.type = type
            self.outputModalities = outputModalities
            self.model = model
            self.instructions = instructions
            self.audio = audio
            self.include = include
            self.tracing = tracing
            self.tools = tools
            self.toolChoice = toolChoice
            self.parallelToolCalls = parallelToolCalls
            self.reasoning = reasoning
            self.maxOutputTokens = maxOutputTokens
            self.truncation = truncation
            self.prompt = prompt
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refer: Hashable, Sendable, JSON.Coded {
        public var targetUri: String

        public init(targetUri: String) {
            self.targetUri = targetUri
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reject: Hashable, Sendable, JSON.Coded {
        public var statusCode: Int64?

        public init(statusCode: Int64? = nil) {
            self.statusCode = statusCode
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls {
    public enum Reply {}
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(sdp: values.sdp, session: values.session)
    }

    public var values: Values { .init(sdp: sdp, session: session) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }

    public static var contentTypes: [String: String] { ["session": "application/json"] }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var sdp: String
        public var session: Microsoft.Azure.OpenAI.Encoded<Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA>?

        public init(sdp: String, session: Microsoft.Azure.OpenAI.Encoded<Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGA>? = nil) {
            self.sdp = sdp
            self.session = session
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Reply.CreateHeaders {
    public static var names: [String] { ["location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.TypeValue {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.OutputModalities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "audio": .audio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .audio: "audio"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.Tracing {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("auto")].contains(json) { return .auto(try String.coder.parse(json: json)) }
                if json.isObject { return .realtimeSessionCreateRequestGaTracing(try Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGATracing.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auto(let value): try String.coder.json(value)
                case .realtimeSessionCreateRequestGaTracing(let value): try Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGATracing.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.Tools {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("mcp") { return .mcpTool(try Microsoft.Azure.OpenAI.MCPTool.coder.parse(json: json)) }
                if json.isObject { return .realtimeFunctionTool(try Microsoft.Azure.OpenAI.RealtimeFunctionTool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .realtimeFunctionTool(let value): try Microsoft.Azure.OpenAI.RealtimeFunctionTool.coder.json(value)
                case .mcpTool(let value): try Microsoft.Azure.OpenAI.MCPTool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.ToolChoice.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "auto": .auto
            case "required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .auto: "auto"
        case .required: "required"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.ToolChoice {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("function") { return .toolChoiceFunction(try Microsoft.Azure.OpenAI.ToolChoiceFunction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp") { return .toolChoiceMcp(try Microsoft.Azure.OpenAI.ToolChoiceMCP.coder.parse(json: json)) }
                if json.isString && [.string("none"), .string("auto"), .string("required")].contains(json) {
                    return .choice(try MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.ToolChoice.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.ToolChoice.Choice.coder.json(value)
                case .toolChoiceFunction(let value): try Microsoft.Azure.OpenAI.ToolChoiceFunction.coder.json(value)
                case .toolChoiceMcp(let value): try Microsoft.Azure.OpenAI.ToolChoiceMCP.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.ToolChoice {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case auto
        case required
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.MaxOutputTokens {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("inf")].contains(json) { return .inf(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .inf(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case realtime
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept {
    public enum OutputModalities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case audio
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept {
    public enum Tracing: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case realtimeSessionCreateRequestGaTracing(Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGATracing)
        case other(JSON)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case realtimeFunctionTool(Microsoft.Azure.OpenAI.RealtimeFunctionTool)
        indirect case mcpTool(Microsoft.Azure.OpenAI.MCPTool)
        case other(JSON)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept {
    public enum ToolChoice: Hashable, Sendable, JSON.Coded {
        indirect case choice(MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.ToolChoice.Choice)
        indirect case toolChoiceFunction(Microsoft.Azure.OpenAI.ToolChoiceFunction)
        indirect case toolChoiceMcp(Microsoft.Azure.OpenAI.ToolChoiceMCP)
        case other(JSON)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept {
    public enum MaxOutputTokens: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case inf(String)
        case other(JSON)
    }
}
