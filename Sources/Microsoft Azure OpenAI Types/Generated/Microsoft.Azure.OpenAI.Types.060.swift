public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: Microsoft.Azure.OpenAI.RunObject.Object
        public var createdAt: Int64
        public var threadId: String
        public var assistantId: String
        public var status: Microsoft.Azure.OpenAI.RunObject.Status
        public var model: String
        public var tools: [Microsoft.Azure.OpenAI.AssistantTool]
        public var truncationStrategy: Microsoft.Azure.OpenAI.TruncationObject
        public var toolChoice: Microsoft.Azure.OpenAI.AssistantsApiToolChoiceOption
        public var parallelToolCalls: Bool
        public var responseFormat: Microsoft.Azure.OpenAI.AssistantsApiResponseFormatOption
        public var requiredAction: Microsoft.Azure.OpenAI.RunObjectRequiredAction?
        public var lastError: Microsoft.Azure.OpenAI.RunObjectLastError?
        public var expiresAt: Int64?
        public var startedAt: Int64?
        public var cancelledAt: Int64?
        public var failedAt: Int64?
        public var completedAt: Int64?
        public var incompleteDetails: Microsoft.Azure.OpenAI.RunObjectIncompleteDetails?
        public var instructions: String?
        public var metadata: JSON?
        public var usage: Microsoft.Azure.OpenAI.RunCompletionUsage?
        public var temperature: Double?
        public var topP: Double?
        public var maxPromptTokens: Int64?
        public var maxCompletionTokens: Int64?

        public init(
            id: String,
            createdAt: Int64,
            threadId: String,
            assistantId: String,
            status: Microsoft.Azure.OpenAI.RunObject.Status,
            model: String,
            tools: [Microsoft.Azure.OpenAI.AssistantTool],
            truncationStrategy: Microsoft.Azure.OpenAI.TruncationObject,
            toolChoice: Microsoft.Azure.OpenAI.AssistantsApiToolChoiceOption,
            parallelToolCalls: Bool,
            responseFormat: Microsoft.Azure.OpenAI.AssistantsApiResponseFormatOption,
            requiredAction: Microsoft.Azure.OpenAI.RunObjectRequiredAction? = nil,
            lastError: Microsoft.Azure.OpenAI.RunObjectLastError? = nil,
            expiresAt: Int64? = nil,
            startedAt: Int64? = nil,
            cancelledAt: Int64? = nil,
            failedAt: Int64? = nil,
            completedAt: Int64? = nil,
            incompleteDetails: Microsoft.Azure.OpenAI.RunObjectIncompleteDetails? = nil,
            instructions: String? = nil,
            metadata: JSON? = nil,
            usage: Microsoft.Azure.OpenAI.RunCompletionUsage? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            maxPromptTokens: Int64? = nil,
            maxCompletionTokens: Int64? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.threadId = threadId
            self.assistantId = assistantId
            self.status = status
            self.model = model
            self.tools = tools
            self.truncationStrategy = truncationStrategy
            self.toolChoice = toolChoice
            self.parallelToolCalls = parallelToolCalls
            self.responseFormat = responseFormat
            self.requiredAction = requiredAction
            self.lastError = lastError
            self.expiresAt = expiresAt
            self.startedAt = startedAt
            self.cancelledAt = cancelledAt
            self.failedAt = failedAt
            self.completedAt = completedAt
            self.incompleteDetails = incompleteDetails
            self.instructions = instructions
            self.metadata = metadata
            self.usage = usage
            self.temperature = temperature
            self.topP = topP
            self.maxPromptTokens = maxPromptTokens
            self.maxCompletionTokens = maxCompletionTokens
            self.object = .threadRun
        }

        private init(
            id: String,
            object: Microsoft.Azure.OpenAI.RunObject.Object,
            createdAt: Int64,
            threadId: String,
            assistantId: String,
            status: Microsoft.Azure.OpenAI.RunObject.Status,
            model: String,
            tools: [Microsoft.Azure.OpenAI.AssistantTool],
            truncationStrategy: Microsoft.Azure.OpenAI.TruncationObject,
            toolChoice: Microsoft.Azure.OpenAI.AssistantsApiToolChoiceOption,
            parallelToolCalls: Bool,
            responseFormat: Microsoft.Azure.OpenAI.AssistantsApiResponseFormatOption,
            requiredAction: Microsoft.Azure.OpenAI.RunObjectRequiredAction?,
            lastError: Microsoft.Azure.OpenAI.RunObjectLastError?,
            expiresAt: Int64?,
            startedAt: Int64?,
            cancelledAt: Int64?,
            failedAt: Int64?,
            completedAt: Int64?,
            incompleteDetails: Microsoft.Azure.OpenAI.RunObjectIncompleteDetails?,
            instructions: String?,
            metadata: JSON?,
            usage: Microsoft.Azure.OpenAI.RunCompletionUsage?,
            temperature: Double?,
            topP: Double?,
            maxPromptTokens: Int64?,
            maxCompletionTokens: Int64?
        ) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.threadId = threadId
            self.assistantId = assistantId
            self.status = status
            self.model = model
            self.tools = tools
            self.truncationStrategy = truncationStrategy
            self.toolChoice = toolChoice
            self.parallelToolCalls = parallelToolCalls
            self.responseFormat = responseFormat
            self.requiredAction = requiredAction
            self.lastError = lastError
            self.expiresAt = expiresAt
            self.startedAt = startedAt
            self.cancelledAt = cancelledAt
            self.failedAt = failedAt
            self.completedAt = completedAt
            self.incompleteDetails = incompleteDetails
            self.instructions = instructions
            self.metadata = metadata
            self.usage = usage
            self.temperature = temperature
            self.topP = topP
            self.maxPromptTokens = maxPromptTokens
            self.maxCompletionTokens = maxCompletionTokens
        }
    }
}

extension Microsoft.Azure.OpenAI.RunObject.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.RunObject.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "in_progress": .inProgress
            case "requires_action": .requiresAction
            case "cancelling": .cancelling
            case "cancelled": .cancelled
            case "failed": .failed
            case "completed": .completed
            case "incomplete": .incomplete
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .inProgress: "in_progress"
        case .requiresAction: "requires_action"
        case .cancelling: "cancelling"
        case .cancelled: "cancelled"
        case .failed: "failed"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.RunObject {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRun = "thread.run"
    }
}

extension Microsoft.Azure.OpenAI.RunObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case inProgress
        case requiresAction
        case cancelling
        case cancelled
        case failed
        case completed
        case incomplete
        case expired
        case other(String)
    }
}
