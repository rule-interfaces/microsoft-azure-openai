public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension MicrosoftAzureOpenAIContracts.API.Threads {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            var steps: MicrosoftAzureOpenAIContracts.API.Threads.Runs.Steps { get }
            func create(_ request: MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.CreateRequest) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.RunObject
            func list(
                threadId: String,
                _ query: MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.ListQuery
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ListRunsResponse
            func create(
                threadId: String,
                _ request: MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.CreateThreadId
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.RunObject
            func get(threadId: String, runId: String) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.RunObject
            func update(
                threadId: String,
                runId: String,
                _ request: MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.Update
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.RunObject
            func cancel(threadId: String, runId: String) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.RunObject
            func submitToolOutputs(
                threadId: String,
                runId: String,
                _ request: MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.SubmitToolOutputs
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.RunObject
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Runs: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.Threads.Runs.CreateRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "threads/runs"
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.CreateRequest.self)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Runs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "threads"
        \.threadId
        "runs"
        HTTP.Query.form(MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.ListQuery.self)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Runs.CreateThreadId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "threads"
        \.threadId
        "runs"
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.CreateThreadId.self)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Runs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "threads"
        \.threadId
        "runs"
        \.runId
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Runs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "threads"
        \.threadId
        "runs"
        \.runId
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.Update.self)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Runs.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "threads"
        \.threadId
        "runs"
        \.runId
        "cancel"
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Runs.SubmitToolOutputs: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "threads"
        \.threadId
        "runs"
        \.runId
        "submit_tool_outputs"
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.SubmitToolOutputs.self)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Runs {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRequest: Hashable, Sendable, JSON.Coded {
        public var assistantId: String
        public var thread: Microsoft.Azure.OpenAI.CreateThreadRequest?
        public var model: String?
        public var instructions: String?
        public var tools: [Microsoft.Azure.OpenAI.AssistantTool]?
        public var toolResources: Microsoft.Azure.OpenAI.CreateThreadAndRunRequestToolResources?
        public var metadata: JSON?
        public var temperature: Double?
        public var topP: Double?
        public var stream: Bool?
        public var maxPromptTokens: Int64?
        public var maxCompletionTokens: Int64?
        public var truncationStrategy: Microsoft.Azure.OpenAI.TruncationObject?
        public var toolChoice: Microsoft.Azure.OpenAI.AssistantsApiToolChoiceOption?
        public var parallelToolCalls: Bool?
        public var responseFormat: Microsoft.Azure.OpenAI.AssistantsApiResponseFormatOption?

        public init(
            assistantId: String,
            thread: Microsoft.Azure.OpenAI.CreateThreadRequest? = nil,
            model: String? = nil,
            instructions: String? = nil,
            tools: [Microsoft.Azure.OpenAI.AssistantTool]? = nil,
            toolResources: Microsoft.Azure.OpenAI.CreateThreadAndRunRequestToolResources? = nil,
            metadata: JSON? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            stream: Bool? = nil,
            maxPromptTokens: Int64? = nil,
            maxCompletionTokens: Int64? = nil,
            truncationStrategy: Microsoft.Azure.OpenAI.TruncationObject? = nil,
            toolChoice: Microsoft.Azure.OpenAI.AssistantsApiToolChoiceOption? = nil,
            parallelToolCalls: Bool? = nil,
            responseFormat: Microsoft.Azure.OpenAI.AssistantsApiResponseFormatOption? = nil
        ) {
            self.assistantId = assistantId
            self.thread = thread
            self.model = model
            self.instructions = instructions
            self.tools = tools
            self.toolResources = toolResources
            self.metadata = metadata
            self.temperature = temperature
            self.topP = topP
            self.stream = stream
            self.maxPromptTokens = maxPromptTokens
            self.maxCompletionTokens = maxCompletionTokens
            self.truncationStrategy = truncationStrategy
            self.toolChoice = toolChoice
            self.parallelToolCalls = parallelToolCalls
            self.responseFormat = responseFormat
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.ListQuery.Order?
        public var after: String?
        public var before: String?

        public init(limit: Int64? = nil, order: MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.ListQuery.Order? = nil, after: String? = nil, before: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
            self.before = before
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateThreadId: Hashable, Sendable, JSON.Coded {
        public var assistantId: String
        public var model: String?
        public var reasoningEffort: MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.CreateThreadId.ReasoningEffort?
        public var instructions: String?
        public var additionalInstructions: String?
        public var additionalMessages: [Microsoft.Azure.OpenAI.CreateMessageRequest]?
        public var tools: [Microsoft.Azure.OpenAI.AssistantTool]?
        public var metadata: JSON?
        public var temperature: Double?
        public var topP: Double?
        public var stream: Bool?
        public var maxPromptTokens: Int64?
        public var maxCompletionTokens: Int64?
        public var truncationStrategy: Microsoft.Azure.OpenAI.TruncationObject?
        public var toolChoice: Microsoft.Azure.OpenAI.AssistantsApiToolChoiceOption?
        public var parallelToolCalls: Bool?
        public var responseFormat: Microsoft.Azure.OpenAI.AssistantsApiResponseFormatOption?

        public init(
            assistantId: String,
            model: String? = nil,
            reasoningEffort: MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.CreateThreadId.ReasoningEffort? = nil,
            instructions: String? = nil,
            additionalInstructions: String? = nil,
            additionalMessages: [Microsoft.Azure.OpenAI.CreateMessageRequest]? = nil,
            tools: [Microsoft.Azure.OpenAI.AssistantTool]? = nil,
            metadata: JSON? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            stream: Bool? = nil,
            maxPromptTokens: Int64? = nil,
            maxCompletionTokens: Int64? = nil,
            truncationStrategy: Microsoft.Azure.OpenAI.TruncationObject? = nil,
            toolChoice: Microsoft.Azure.OpenAI.AssistantsApiToolChoiceOption? = nil,
            parallelToolCalls: Bool? = nil,
            responseFormat: Microsoft.Azure.OpenAI.AssistantsApiResponseFormatOption? = nil
        ) {
            self.assistantId = assistantId
            self.model = model
            self.reasoningEffort = reasoningEffort
            self.instructions = instructions
            self.additionalInstructions = additionalInstructions
            self.additionalMessages = additionalMessages
            self.tools = tools
            self.metadata = metadata
            self.temperature = temperature
            self.topP = topP
            self.stream = stream
            self.maxPromptTokens = maxPromptTokens
            self.maxCompletionTokens = maxCompletionTokens
            self.truncationStrategy = truncationStrategy
            self.toolChoice = toolChoice
            self.parallelToolCalls = parallelToolCalls
            self.responseFormat = responseFormat
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var metadata: JSON?

        public init(metadata: JSON? = nil) {
            self.metadata = metadata
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitToolOutputs: Hashable, Sendable, JSON.Coded {
        public var toolOutputs: [Microsoft.Azure.OpenAI.SubmitToolOutputsRunRequestToolOutputs]
        public var stream: Bool?

        public init(toolOutputs: [Microsoft.Azure.OpenAI.SubmitToolOutputsRunRequestToolOutputs], stream: Bool? = nil) {
            self.toolOutputs = toolOutputs
            self.stream = stream
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.CreateThreadId.ReasoningEffort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "minimal": .minimal
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "xhigh": .xhigh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .minimal: "minimal"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .xhigh: "xhigh"
        case .other(let value): value
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.CreateThreadId {
    public enum ReasoningEffort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case minimal
        case low
        case medium
        case high
        case xhigh
        case other(String)
    }
}
