public import Async_Sequence
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension MicrosoftAzureOpenAIContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Responses: Responses.Interface, Sendable {
        public protocol Interface {
            var inputItems: MicrosoftAzureOpenAIContracts.API.Responses.InputItems { get }
            func createStream(
                _ request: MicrosoftAzureOpenAIContracts.API.Responses.Request.Create
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> Async.Sequence.Witness<Microsoft.Azure.OpenAI.ResponseStreamEvent, Microsoft.Azure.OpenAI.Failure>
            func create(
                _ request: MicrosoftAzureOpenAIContracts.API.Responses.Request.Create
            ) async throws(Microsoft.Azure.OpenAI.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Responses.Reply.CreateHeaders, MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create>
            func getStream(
                responseId: String,
                _ query: MicrosoftAzureOpenAIContracts.API.Responses.Request.GetQuery
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> Async.Sequence.Witness<Microsoft.Azure.OpenAI.ResponseStreamEvent, Microsoft.Azure.OpenAI.Failure>
            func get(
                responseId: String,
                _ query: MicrosoftAzureOpenAIContracts.API.Responses.Request.GetQuery
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Responses.Reply.GetHeaders, MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get>
            func delete(
                responseId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Responses.Reply.DeleteHeaders, MicrosoftAzureOpenAIContracts.API.Responses.Reply.Delete>
            func cancel(
                responseId: String
            ) async throws(Microsoft.Azure.OpenAI.Failure)
                -> HTTP.Reply.Message<MicrosoftAzureOpenAIContracts.API.Responses.Reply.CancelHeaders, MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel>
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.Responses.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "responses"
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.self, marking: "stream", as: false)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Responses.Reply.CreateHeaders>,
                HTTP.Reply.JSON<MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Responses.Reply.CreateHeaders.self), HTTP.Reply.JSON(MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.CreateStream: HTTP.Streaming {
    public typealias Part = Microsoft.Azure.OpenAI.ResponseStreamEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "responses"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .part("type", ["response.completed", "response.failed", "response.incomplete"])) }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "responses"
        \.responseId
        HTTP.Query.form(MicrosoftAzureOpenAIContracts.API.Responses.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Responses.Reply.GetHeaders>,
                HTTP.Reply.JSON<MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Responses.Reply.GetHeaders.self), HTTP.Reply.JSON(MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.GetStream: HTTP.Streaming {
    public typealias Part = Microsoft.Azure.OpenAI.ResponseStreamEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "responses"
        \.responseId
        HTTP.Query.Pair("stream", "true")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Query.form(MicrosoftAzureOpenAIContracts.API.Responses.Request.GetQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .part("type", ["response.completed", "response.failed", "response.incomplete"])) }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "responses"
        \.responseId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Responses.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<MicrosoftAzureOpenAIContracts.API.Responses.Reply.Delete.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Responses.Reply.DeleteHeaders.self), HTTP.Reply.JSON(MicrosoftAzureOpenAIContracts.API.Responses.Reply.Delete.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "responses"
        \.responseId
        "cancel"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, MicrosoftAzureOpenAIContracts.API.Responses.Reply.CancelHeaders>,
                HTTP.Reply.JSON<MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.Codec>
            >,
            Microsoft.Azure.OpenAI.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(MicrosoftAzureOpenAIContracts.API.Responses.Reply.CancelHeaders.self), HTTP.Reply.JSON(MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.coder)),
            or: Microsoft.Azure.OpenAI.Failure.refusal
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var metadata: JSON?
        public var topLogprobs: Int64?
        public var temperature: Double?
        public var topP: Double?
        public var user: String?
        public var safetyIdentifier: String?
        public var promptCacheKey: String?
        public var promptCacheRetention: MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.PromptCacheRetention?
        public var previousResponseId: String?
        public var model: String?
        public var reasoning: Microsoft.Azure.OpenAI.Reasoning?
        public var background: Bool?
        public var maxToolCalls: Int64?
        public var text: Microsoft.Azure.OpenAI.ResponseTextParam?
        public var tools: [Microsoft.Azure.OpenAI.Tool]?
        public var toolChoice: MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.ToolChoice?
        public var prompt: Microsoft.Azure.OpenAI.Prompt?
        public var truncation: MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.Truncation?
        public var input: Microsoft.Azure.OpenAI.InputParam?
        public var include: [Microsoft.Azure.OpenAI.IncludeEnum]?
        public var parallelToolCalls: Bool?
        public var store: Bool?
        public var instructions: String?
        public var streamOptions: Microsoft.Azure.OpenAI.ResponseStreamOptions?
        public var conversation: Microsoft.Azure.OpenAI.ConversationParam?
        public var contextManagement: [Microsoft.Azure.OpenAI.ContextManagementParam]?
        public var maxOutputTokens: Int64?

        public init(
            metadata: JSON? = nil,
            topLogprobs: Int64? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            user: String? = nil,
            safetyIdentifier: String? = nil,
            promptCacheKey: String? = nil,
            promptCacheRetention: MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.PromptCacheRetention? = nil,
            previousResponseId: String? = nil,
            model: String? = nil,
            reasoning: Microsoft.Azure.OpenAI.Reasoning? = nil,
            background: Bool? = nil,
            maxToolCalls: Int64? = nil,
            text: Microsoft.Azure.OpenAI.ResponseTextParam? = nil,
            tools: [Microsoft.Azure.OpenAI.Tool]? = nil,
            toolChoice: MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.ToolChoice? = nil,
            prompt: Microsoft.Azure.OpenAI.Prompt? = nil,
            truncation: MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.Truncation? = nil,
            input: Microsoft.Azure.OpenAI.InputParam? = nil,
            include: [Microsoft.Azure.OpenAI.IncludeEnum]? = nil,
            parallelToolCalls: Bool? = nil,
            store: Bool? = nil,
            instructions: String? = nil,
            streamOptions: Microsoft.Azure.OpenAI.ResponseStreamOptions? = nil,
            conversation: Microsoft.Azure.OpenAI.ConversationParam? = nil,
            contextManagement: [Microsoft.Azure.OpenAI.ContextManagementParam]? = nil,
            maxOutputTokens: Int64? = nil
        ) {
            self.metadata = metadata
            self.topLogprobs = topLogprobs
            self.temperature = temperature
            self.topP = topP
            self.user = user
            self.safetyIdentifier = safetyIdentifier
            self.promptCacheKey = promptCacheKey
            self.promptCacheRetention = promptCacheRetention
            self.previousResponseId = previousResponseId
            self.model = model
            self.reasoning = reasoning
            self.background = background
            self.maxToolCalls = maxToolCalls
            self.text = text
            self.tools = tools
            self.toolChoice = toolChoice
            self.prompt = prompt
            self.truncation = truncation
            self.input = input
            self.include = include
            self.parallelToolCalls = parallelToolCalls
            self.store = store
            self.instructions = instructions
            self.streamOptions = streamOptions
            self.conversation = conversation
            self.contextManagement = contextManagement
            self.maxOutputTokens = maxOutputTokens
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("include[]")
        public var include: [String]?
        public var startingAfter: Int32?
        public var includeObfuscation: Bool?

        public init(include: [String]? = nil, startingAfter: Int32? = nil, includeObfuscation: Bool? = nil) {
            self.include = include
            self.startingAfter = startingAfter
            self.includeObfuscation = includeObfuscation
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses {
    public enum Reply {}
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.Object
        public var createdAt: Int64
        public var output: [Microsoft.Azure.OpenAI.OutputItem]
        public var parallelToolCalls: Bool
        public var metadata: JSON?
        public var topLogprobs: Int64?
        public var temperature: Double?
        public var topP: Double?
        public var user: String?
        public var safetyIdentifier: String?
        public var promptCacheKey: String?
        public var promptCacheRetention: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.PromptCacheRetention?
        public var previousResponseId: String?
        public var model: String?
        public var reasoning: Microsoft.Azure.OpenAI.Reasoning?
        public var background: Bool?
        public var maxToolCalls: Int64?
        public var text: Microsoft.Azure.OpenAI.ResponseTextParam?
        public var tools: [Microsoft.Azure.OpenAI.Tool]?
        public var toolChoice: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.ToolChoice?
        public var prompt: Microsoft.Azure.OpenAI.Prompt?
        public var truncation: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.Truncation?
        public var status: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.Status?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var error: Microsoft.Azure.OpenAI.ResponseError?
        public var incompleteDetails: Microsoft.Azure.OpenAI.ResponseIncompleteDetails?
        public var instructions: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.Instructions?
        public var outputText: String?
        public var usage: Microsoft.Azure.OpenAI.ResponseUsage?
        public var conversation: Microsoft.Azure.OpenAI.ConversationReference?
        public var maxOutputTokens: Int64?
        public var contentFilters: [Microsoft.Azure.OpenAI.ContentFilterForResponsesAPI]?

        @inline(never)
        public init(
            id: String,
            createdAt: Int64,
            output: [Microsoft.Azure.OpenAI.OutputItem],
            parallelToolCalls: Bool,
            metadata: JSON? = nil,
            topLogprobs: Int64? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            user: String? = nil,
            safetyIdentifier: String? = nil,
            promptCacheKey: String? = nil,
            promptCacheRetention: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.PromptCacheRetention? = nil,
            previousResponseId: String? = nil,
            model: String? = nil,
            reasoning: Microsoft.Azure.OpenAI.Reasoning? = nil,
            background: Bool? = nil,
            maxToolCalls: Int64? = nil,
            text: Microsoft.Azure.OpenAI.ResponseTextParam? = nil,
            tools: [Microsoft.Azure.OpenAI.Tool]? = nil,
            toolChoice: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.ToolChoice? = nil,
            prompt: Microsoft.Azure.OpenAI.Prompt? = nil,
            truncation: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.Truncation? = nil,
            status: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.Status? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            error: Microsoft.Azure.OpenAI.ResponseError? = nil,
            incompleteDetails: Microsoft.Azure.OpenAI.ResponseIncompleteDetails? = nil,
            instructions: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.Instructions? = nil,
            outputText: String? = nil,
            usage: Microsoft.Azure.OpenAI.ResponseUsage? = nil,
            conversation: Microsoft.Azure.OpenAI.ConversationReference? = nil,
            maxOutputTokens: Int64? = nil,
            contentFilters: [Microsoft.Azure.OpenAI.ContentFilterForResponsesAPI]? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.output = output
            self.parallelToolCalls = parallelToolCalls
            self.metadata = metadata
            self.topLogprobs = topLogprobs
            self.temperature = temperature
            self.topP = topP
            self.user = user
            self.safetyIdentifier = safetyIdentifier
            self.promptCacheKey = promptCacheKey
            self.promptCacheRetention = promptCacheRetention
            self.previousResponseId = previousResponseId
            self.model = model
            self.reasoning = reasoning
            self.background = background
            self.maxToolCalls = maxToolCalls
            self.text = text
            self.tools = tools
            self.toolChoice = toolChoice
            self.prompt = prompt
            self.truncation = truncation
            self.status = status
            self.completedAt = completedAt
            self.error = error
            self.incompleteDetails = incompleteDetails
            self.instructions = instructions
            self.outputText = outputText
            self.usage = usage
            self.conversation = conversation
            self.maxOutputTokens = maxOutputTokens
            self.contentFilters = contentFilters
            self.object = .response
        }

        private init(
            id: String,
            object: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.Object,
            createdAt: Int64,
            output: [Microsoft.Azure.OpenAI.OutputItem],
            parallelToolCalls: Bool,
            metadata: JSON?,
            topLogprobs: Int64?,
            temperature: Double?,
            topP: Double?,
            user: String?,
            safetyIdentifier: String?,
            promptCacheKey: String?,
            promptCacheRetention: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.PromptCacheRetention?,
            previousResponseId: String?,
            model: String?,
            reasoning: Microsoft.Azure.OpenAI.Reasoning?,
            background: Bool?,
            maxToolCalls: Int64?,
            text: Microsoft.Azure.OpenAI.ResponseTextParam?,
            tools: [Microsoft.Azure.OpenAI.Tool]?,
            toolChoice: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.ToolChoice?,
            prompt: Microsoft.Azure.OpenAI.Prompt?,
            truncation: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.Truncation?,
            status: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.Status?,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            error: Microsoft.Azure.OpenAI.ResponseError?,
            incompleteDetails: Microsoft.Azure.OpenAI.ResponseIncompleteDetails?,
            instructions: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.Instructions?,
            outputText: String?,
            usage: Microsoft.Azure.OpenAI.ResponseUsage?,
            conversation: Microsoft.Azure.OpenAI.ConversationReference?,
            maxOutputTokens: Int64?,
            contentFilters: [Microsoft.Azure.OpenAI.ContentFilterForResponsesAPI]?
        ) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.output = output
            self.parallelToolCalls = parallelToolCalls
            self.metadata = metadata
            self.topLogprobs = topLogprobs
            self.temperature = temperature
            self.topP = topP
            self.user = user
            self.safetyIdentifier = safetyIdentifier
            self.promptCacheKey = promptCacheKey
            self.promptCacheRetention = promptCacheRetention
            self.previousResponseId = previousResponseId
            self.model = model
            self.reasoning = reasoning
            self.background = background
            self.maxToolCalls = maxToolCalls
            self.text = text
            self.tools = tools
            self.toolChoice = toolChoice
            self.prompt = prompt
            self.truncation = truncation
            self.status = status
            self.completedAt = completedAt
            self.error = error
            self.incompleteDetails = incompleteDetails
            self.instructions = instructions
            self.outputText = outputText
            self.usage = usage
            self.conversation = conversation
            self.maxOutputTokens = maxOutputTokens
            self.contentFilters = contentFilters
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.Object
        public var createdAt: Int64
        public var output: [Microsoft.Azure.OpenAI.OutputItem]
        public var parallelToolCalls: Bool
        public var metadata: JSON?
        public var topLogprobs: Int64?
        public var temperature: Double?
        public var topP: Double?
        public var user: String?
        public var safetyIdentifier: String?
        public var promptCacheKey: String?
        public var promptCacheRetention: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.PromptCacheRetention?
        public var previousResponseId: String?
        public var model: String?
        public var reasoning: Microsoft.Azure.OpenAI.Reasoning?
        public var background: Bool?
        public var maxToolCalls: Int64?
        public var text: Microsoft.Azure.OpenAI.ResponseTextParam?
        public var tools: [Microsoft.Azure.OpenAI.Tool]?
        public var toolChoice: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.ToolChoice?
        public var prompt: Microsoft.Azure.OpenAI.Prompt?
        public var truncation: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.Truncation?
        public var status: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.Status?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var error: Microsoft.Azure.OpenAI.ResponseError?
        public var incompleteDetails: Microsoft.Azure.OpenAI.ResponseIncompleteDetails?
        public var instructions: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.Instructions?
        public var outputText: String?
        public var usage: Microsoft.Azure.OpenAI.ResponseUsage?
        public var conversation: Microsoft.Azure.OpenAI.ConversationReference?
        public var maxOutputTokens: Int64?
        public var contentFilters: [Microsoft.Azure.OpenAI.ContentFilterForResponsesAPI]?

        @inline(never)
        public init(
            id: String,
            createdAt: Int64,
            output: [Microsoft.Azure.OpenAI.OutputItem],
            parallelToolCalls: Bool,
            metadata: JSON? = nil,
            topLogprobs: Int64? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            user: String? = nil,
            safetyIdentifier: String? = nil,
            promptCacheKey: String? = nil,
            promptCacheRetention: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.PromptCacheRetention? = nil,
            previousResponseId: String? = nil,
            model: String? = nil,
            reasoning: Microsoft.Azure.OpenAI.Reasoning? = nil,
            background: Bool? = nil,
            maxToolCalls: Int64? = nil,
            text: Microsoft.Azure.OpenAI.ResponseTextParam? = nil,
            tools: [Microsoft.Azure.OpenAI.Tool]? = nil,
            toolChoice: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.ToolChoice? = nil,
            prompt: Microsoft.Azure.OpenAI.Prompt? = nil,
            truncation: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.Truncation? = nil,
            status: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.Status? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            error: Microsoft.Azure.OpenAI.ResponseError? = nil,
            incompleteDetails: Microsoft.Azure.OpenAI.ResponseIncompleteDetails? = nil,
            instructions: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.Instructions? = nil,
            outputText: String? = nil,
            usage: Microsoft.Azure.OpenAI.ResponseUsage? = nil,
            conversation: Microsoft.Azure.OpenAI.ConversationReference? = nil,
            maxOutputTokens: Int64? = nil,
            contentFilters: [Microsoft.Azure.OpenAI.ContentFilterForResponsesAPI]? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.output = output
            self.parallelToolCalls = parallelToolCalls
            self.metadata = metadata
            self.topLogprobs = topLogprobs
            self.temperature = temperature
            self.topP = topP
            self.user = user
            self.safetyIdentifier = safetyIdentifier
            self.promptCacheKey = promptCacheKey
            self.promptCacheRetention = promptCacheRetention
            self.previousResponseId = previousResponseId
            self.model = model
            self.reasoning = reasoning
            self.background = background
            self.maxToolCalls = maxToolCalls
            self.text = text
            self.tools = tools
            self.toolChoice = toolChoice
            self.prompt = prompt
            self.truncation = truncation
            self.status = status
            self.completedAt = completedAt
            self.error = error
            self.incompleteDetails = incompleteDetails
            self.instructions = instructions
            self.outputText = outputText
            self.usage = usage
            self.conversation = conversation
            self.maxOutputTokens = maxOutputTokens
            self.contentFilters = contentFilters
            self.object = .response
        }

        private init(
            id: String,
            object: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.Object,
            createdAt: Int64,
            output: [Microsoft.Azure.OpenAI.OutputItem],
            parallelToolCalls: Bool,
            metadata: JSON?,
            topLogprobs: Int64?,
            temperature: Double?,
            topP: Double?,
            user: String?,
            safetyIdentifier: String?,
            promptCacheKey: String?,
            promptCacheRetention: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.PromptCacheRetention?,
            previousResponseId: String?,
            model: String?,
            reasoning: Microsoft.Azure.OpenAI.Reasoning?,
            background: Bool?,
            maxToolCalls: Int64?,
            text: Microsoft.Azure.OpenAI.ResponseTextParam?,
            tools: [Microsoft.Azure.OpenAI.Tool]?,
            toolChoice: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.ToolChoice?,
            prompt: Microsoft.Azure.OpenAI.Prompt?,
            truncation: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.Truncation?,
            status: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.Status?,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            error: Microsoft.Azure.OpenAI.ResponseError?,
            incompleteDetails: Microsoft.Azure.OpenAI.ResponseIncompleteDetails?,
            instructions: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.Instructions?,
            outputText: String?,
            usage: Microsoft.Azure.OpenAI.ResponseUsage?,
            conversation: Microsoft.Azure.OpenAI.ConversationReference?,
            maxOutputTokens: Int64?,
            contentFilters: [Microsoft.Azure.OpenAI.ContentFilterForResponsesAPI]?
        ) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.output = output
            self.parallelToolCalls = parallelToolCalls
            self.metadata = metadata
            self.topLogprobs = topLogprobs
            self.temperature = temperature
            self.topP = topP
            self.user = user
            self.safetyIdentifier = safetyIdentifier
            self.promptCacheKey = promptCacheKey
            self.promptCacheRetention = promptCacheRetention
            self.previousResponseId = previousResponseId
            self.model = model
            self.reasoning = reasoning
            self.background = background
            self.maxToolCalls = maxToolCalls
            self.text = text
            self.tools = tools
            self.toolChoice = toolChoice
            self.prompt = prompt
            self.truncation = truncation
            self.status = status
            self.completedAt = completedAt
            self.error = error
            self.incompleteDetails = incompleteDetails
            self.instructions = instructions
            self.outputText = outputText
            self.usage = usage
            self.conversation = conversation
            self.maxOutputTokens = maxOutputTokens
            self.contentFilters = contentFilters
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply {
    public struct DeleteHeaders: Hashable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public let object: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Delete.Object
        public var id: String
        public let deleted: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Delete.Deleted

        public init(id: String) {
            self.id = id
            self.object = .responseDeleted
            self.deleted = .`true`
        }

        private init(object: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Delete.Object, id: String, deleted: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Delete.Deleted) {
            self.object = object
            self.id = id
            self.deleted = deleted
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply {
    public struct CancelHeaders: Hashable, HTTP.Header.Record {
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.Object
        public var createdAt: Int64
        public var output: [Microsoft.Azure.OpenAI.OutputItem]
        public var parallelToolCalls: Bool
        public var metadata: JSON?
        public var topLogprobs: Int64?
        public var temperature: Double?
        public var topP: Double?
        public var user: String?
        public var safetyIdentifier: String?
        public var promptCacheKey: String?
        public var promptCacheRetention: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.PromptCacheRetention?
        public var previousResponseId: String?
        public var model: String?
        public var reasoning: Microsoft.Azure.OpenAI.Reasoning?
        public var background: Bool?
        public var maxToolCalls: Int64?
        public var text: Microsoft.Azure.OpenAI.ResponseTextParam?
        public var tools: [Microsoft.Azure.OpenAI.Tool]?
        public var toolChoice: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.ToolChoice?
        public var prompt: Microsoft.Azure.OpenAI.Prompt?
        public var truncation: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.Truncation?
        public var status: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.Status?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var error: Microsoft.Azure.OpenAI.ResponseError?
        public var incompleteDetails: Microsoft.Azure.OpenAI.ResponseIncompleteDetails?
        public var instructions: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.Instructions?
        public var outputText: String?
        public var usage: Microsoft.Azure.OpenAI.ResponseUsage?
        public var conversation: Microsoft.Azure.OpenAI.ConversationReference?
        public var maxOutputTokens: Int64?
        public var contentFilters: [Microsoft.Azure.OpenAI.ContentFilterForResponsesAPI]?

        @inline(never)
        public init(
            id: String,
            createdAt: Int64,
            output: [Microsoft.Azure.OpenAI.OutputItem],
            parallelToolCalls: Bool,
            metadata: JSON? = nil,
            topLogprobs: Int64? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            user: String? = nil,
            safetyIdentifier: String? = nil,
            promptCacheKey: String? = nil,
            promptCacheRetention: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.PromptCacheRetention? = nil,
            previousResponseId: String? = nil,
            model: String? = nil,
            reasoning: Microsoft.Azure.OpenAI.Reasoning? = nil,
            background: Bool? = nil,
            maxToolCalls: Int64? = nil,
            text: Microsoft.Azure.OpenAI.ResponseTextParam? = nil,
            tools: [Microsoft.Azure.OpenAI.Tool]? = nil,
            toolChoice: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.ToolChoice? = nil,
            prompt: Microsoft.Azure.OpenAI.Prompt? = nil,
            truncation: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.Truncation? = nil,
            status: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.Status? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            error: Microsoft.Azure.OpenAI.ResponseError? = nil,
            incompleteDetails: Microsoft.Azure.OpenAI.ResponseIncompleteDetails? = nil,
            instructions: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.Instructions? = nil,
            outputText: String? = nil,
            usage: Microsoft.Azure.OpenAI.ResponseUsage? = nil,
            conversation: Microsoft.Azure.OpenAI.ConversationReference? = nil,
            maxOutputTokens: Int64? = nil,
            contentFilters: [Microsoft.Azure.OpenAI.ContentFilterForResponsesAPI]? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.output = output
            self.parallelToolCalls = parallelToolCalls
            self.metadata = metadata
            self.topLogprobs = topLogprobs
            self.temperature = temperature
            self.topP = topP
            self.user = user
            self.safetyIdentifier = safetyIdentifier
            self.promptCacheKey = promptCacheKey
            self.promptCacheRetention = promptCacheRetention
            self.previousResponseId = previousResponseId
            self.model = model
            self.reasoning = reasoning
            self.background = background
            self.maxToolCalls = maxToolCalls
            self.text = text
            self.tools = tools
            self.toolChoice = toolChoice
            self.prompt = prompt
            self.truncation = truncation
            self.status = status
            self.completedAt = completedAt
            self.error = error
            self.incompleteDetails = incompleteDetails
            self.instructions = instructions
            self.outputText = outputText
            self.usage = usage
            self.conversation = conversation
            self.maxOutputTokens = maxOutputTokens
            self.contentFilters = contentFilters
            self.object = .response
        }

        private init(
            id: String,
            object: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.Object,
            createdAt: Int64,
            output: [Microsoft.Azure.OpenAI.OutputItem],
            parallelToolCalls: Bool,
            metadata: JSON?,
            topLogprobs: Int64?,
            temperature: Double?,
            topP: Double?,
            user: String?,
            safetyIdentifier: String?,
            promptCacheKey: String?,
            promptCacheRetention: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.PromptCacheRetention?,
            previousResponseId: String?,
            model: String?,
            reasoning: Microsoft.Azure.OpenAI.Reasoning?,
            background: Bool?,
            maxToolCalls: Int64?,
            text: Microsoft.Azure.OpenAI.ResponseTextParam?,
            tools: [Microsoft.Azure.OpenAI.Tool]?,
            toolChoice: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.ToolChoice?,
            prompt: Microsoft.Azure.OpenAI.Prompt?,
            truncation: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.Truncation?,
            status: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.Status?,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            error: Microsoft.Azure.OpenAI.ResponseError?,
            incompleteDetails: Microsoft.Azure.OpenAI.ResponseIncompleteDetails?,
            instructions: MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.Instructions?,
            outputText: String?,
            usage: Microsoft.Azure.OpenAI.ResponseUsage?,
            conversation: Microsoft.Azure.OpenAI.ConversationReference?,
            maxOutputTokens: Int64?,
            contentFilters: [Microsoft.Azure.OpenAI.ContentFilterForResponsesAPI]?
        ) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.output = output
            self.parallelToolCalls = parallelToolCalls
            self.metadata = metadata
            self.topLogprobs = topLogprobs
            self.temperature = temperature
            self.topP = topP
            self.user = user
            self.safetyIdentifier = safetyIdentifier
            self.promptCacheKey = promptCacheKey
            self.promptCacheRetention = promptCacheRetention
            self.previousResponseId = previousResponseId
            self.model = model
            self.reasoning = reasoning
            self.background = background
            self.maxToolCalls = maxToolCalls
            self.text = text
            self.tools = tools
            self.toolChoice = toolChoice
            self.prompt = prompt
            self.truncation = truncation
            self.status = status
            self.completedAt = completedAt
            self.error = error
            self.incompleteDetails = incompleteDetails
            self.instructions = instructions
            self.outputText = outputText
            self.usage = usage
            self.conversation = conversation
            self.maxOutputTokens = maxOutputTokens
            self.contentFilters = contentFilters
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.PromptCacheRetention {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_memory": .inMemory
            case "24h": ._24H
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inMemory: "in_memory"
        case ._24H: "24h"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.ToolChoice.Choice {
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

extension MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.ToolChoice {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("none"), .string("auto"), .string("required")].contains(json) {
                    return .choice(try MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.ToolChoice.Choice.coder.parse(json: json))
                }
                if json.isObject { return .any(try Microsoft.Azure.OpenAI.ToolChoiceParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.ToolChoice.Choice.coder.json(value)
                case .any(let value): try Microsoft.Azure.OpenAI.ToolChoiceParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.ToolChoice {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case auto
        case required
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.Truncation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Request.Create {
    public enum PromptCacheRetention: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inMemory
        case _24H
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Request.Create {
    public enum ToolChoice: Hashable, Sendable, JSON.Coded {
        indirect case choice(MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.ToolChoice.Choice)
        indirect case any(Microsoft.Azure.OpenAI.ToolChoiceParam)
        case other(JSON)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Request.Create {
    public enum Truncation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case disabled
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.CreateHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.PromptCacheRetention {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_memory": .inMemory
            case "24h": ._24H
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inMemory: "in_memory"
        case ._24H: "24h"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.ToolChoice.Choice {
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

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.ToolChoice {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("none"), .string("auto"), .string("required")].contains(json) {
                    return .choice(try MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.ToolChoice.Choice.coder.parse(json: json))
                }
                if json.isObject { return .any(try Microsoft.Azure.OpenAI.ToolChoiceParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.ToolChoice.Choice.coder.json(value)
                case .any(let value): try Microsoft.Azure.OpenAI.ToolChoiceParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.ToolChoice {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case auto
        case required
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.Truncation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.Object {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "failed": .failed
            case "in_progress": .inProgress
            case "cancelled": .cancelled
            case "queued": .queued
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .failed: "failed"
        case .inProgress: "in_progress"
        case .cancelled: "cancelled"
        case .queued: "queued"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.Instructions {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Microsoft.Azure.OpenAI.InputItem.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Microsoft.Azure.OpenAI.InputItem.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create {
    public enum PromptCacheRetention: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inMemory
        case _24H
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create {
    public enum ToolChoice: Hashable, Sendable, JSON.Coded {
        indirect case choice(MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.ToolChoice.Choice)
        indirect case any(Microsoft.Azure.OpenAI.ToolChoiceParam)
        case other(JSON)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create {
    public enum Truncation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case disabled
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case response
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case failed
        case inProgress
        case cancelled
        case queued
        case incomplete
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create {
    public enum Instructions: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Microsoft.Azure.OpenAI.InputItem])
        case other(JSON)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.GetHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.PromptCacheRetention {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_memory": .inMemory
            case "24h": ._24H
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inMemory: "in_memory"
        case ._24H: "24h"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.ToolChoice.Choice {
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

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.ToolChoice {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("none"), .string("auto"), .string("required")].contains(json) {
                    return .choice(try MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.ToolChoice.Choice.coder.parse(json: json))
                }
                if json.isObject { return .any(try Microsoft.Azure.OpenAI.ToolChoiceParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.ToolChoice.Choice.coder.json(value)
                case .any(let value): try Microsoft.Azure.OpenAI.ToolChoiceParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.ToolChoice {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case auto
        case required
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.Truncation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.Object {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "failed": .failed
            case "in_progress": .inProgress
            case "cancelled": .cancelled
            case "queued": .queued
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .failed: "failed"
        case .inProgress: "in_progress"
        case .cancelled: "cancelled"
        case .queued: "queued"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.Instructions {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Microsoft.Azure.OpenAI.InputItem.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Microsoft.Azure.OpenAI.InputItem.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get {
    public enum PromptCacheRetention: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inMemory
        case _24H
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get {
    public enum ToolChoice: Hashable, Sendable, JSON.Coded {
        indirect case choice(MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.ToolChoice.Choice)
        indirect case any(Microsoft.Azure.OpenAI.ToolChoiceParam)
        case other(JSON)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get {
    public enum Truncation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case disabled
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case response
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case failed
        case inProgress
        case cancelled
        case queued
        case incomplete
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get {
    public enum Instructions: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Microsoft.Azure.OpenAI.InputItem])
        case other(JSON)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.DeleteHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Delete.Object {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Delete.Deleted {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Delete {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseDeleted = "response.deleted"
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Delete {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.CancelHeaders {
    public static var names: [String] { ["apim-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apimRequestId: values.apimRequestId)
    }

    public var values: Values { .init(apimRequestId: apimRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.CancelHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("apim-request-id")
        public var apimRequestId: String?

        public init(apimRequestId: String? = nil) {
            self.apimRequestId = apimRequestId
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.PromptCacheRetention {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_memory": .inMemory
            case "24h": ._24H
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inMemory: "in_memory"
        case ._24H: "24h"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.ToolChoice.Choice {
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

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.ToolChoice {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("none"), .string("auto"), .string("required")].contains(json) {
                    return .choice(try MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.ToolChoice.Choice.coder.parse(json: json))
                }
                if json.isObject { return .any(try Microsoft.Azure.OpenAI.ToolChoiceParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.ToolChoice.Choice.coder.json(value)
                case .any(let value): try Microsoft.Azure.OpenAI.ToolChoiceParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.ToolChoice {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case auto
        case required
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.Truncation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.Object {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "failed": .failed
            case "in_progress": .inProgress
            case "cancelled": .cancelled
            case "queued": .queued
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .failed: "failed"
        case .inProgress: "in_progress"
        case .cancelled: "cancelled"
        case .queued: "queued"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.Instructions {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Microsoft.Azure.OpenAI.InputItem.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Microsoft.Azure.OpenAI.InputItem.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel {
    public enum PromptCacheRetention: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inMemory
        case _24H
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel {
    public enum ToolChoice: Hashable, Sendable, JSON.Coded {
        indirect case choice(MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.ToolChoice.Choice)
        indirect case any(Microsoft.Azure.OpenAI.ToolChoiceParam)
        case other(JSON)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel {
    public enum Truncation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case disabled
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case response
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case failed
        case inProgress
        case cancelled
        case queued
        case incomplete
        case other(String)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel {
    public enum Instructions: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Microsoft.Azure.OpenAI.InputItem])
        case other(JSON)
    }
}
