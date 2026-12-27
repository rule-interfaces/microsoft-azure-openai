public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: Microsoft.Azure.OpenAI.RunStepObject.Object
        public var createdAt: Int64
        public var assistantId: String
        public var threadId: String
        public var runId: String
        public var type: Microsoft.Azure.OpenAI.RunStepObject.TypeValue
        public var status: Microsoft.Azure.OpenAI.RunStepObject.Status
        public var stepDetails: Microsoft.Azure.OpenAI.RunStepObject.StepDetails
        public var usage: Microsoft.Azure.OpenAI.RunStepCompletionUsage
        public var lastError: Microsoft.Azure.OpenAI.RunStepObjectLastError?
        public var expiredAt: Int64?
        public var cancelledAt: Int64?
        public var failedAt: Int64?
        public var completedAt: Int64?
        public var metadata: JSON?

        public init(
            id: String,
            createdAt: Int64,
            assistantId: String,
            threadId: String,
            runId: String,
            type: Microsoft.Azure.OpenAI.RunStepObject.TypeValue,
            status: Microsoft.Azure.OpenAI.RunStepObject.Status,
            stepDetails: Microsoft.Azure.OpenAI.RunStepObject.StepDetails,
            usage: Microsoft.Azure.OpenAI.RunStepCompletionUsage,
            lastError: Microsoft.Azure.OpenAI.RunStepObjectLastError? = nil,
            expiredAt: Int64? = nil,
            cancelledAt: Int64? = nil,
            failedAt: Int64? = nil,
            completedAt: Int64? = nil,
            metadata: JSON? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.assistantId = assistantId
            self.threadId = threadId
            self.runId = runId
            self.type = type
            self.status = status
            self.stepDetails = stepDetails
            self.usage = usage
            self.lastError = lastError
            self.expiredAt = expiredAt
            self.cancelledAt = cancelledAt
            self.failedAt = failedAt
            self.completedAt = completedAt
            self.metadata = metadata
            self.object = .threadRunStep
        }

        private init(
            id: String,
            object: Microsoft.Azure.OpenAI.RunStepObject.Object,
            createdAt: Int64,
            assistantId: String,
            threadId: String,
            runId: String,
            type: Microsoft.Azure.OpenAI.RunStepObject.TypeValue,
            status: Microsoft.Azure.OpenAI.RunStepObject.Status,
            stepDetails: Microsoft.Azure.OpenAI.RunStepObject.StepDetails,
            usage: Microsoft.Azure.OpenAI.RunStepCompletionUsage,
            lastError: Microsoft.Azure.OpenAI.RunStepObjectLastError?,
            expiredAt: Int64?,
            cancelledAt: Int64?,
            failedAt: Int64?,
            completedAt: Int64?,
            metadata: JSON?
        ) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.assistantId = assistantId
            self.threadId = threadId
            self.runId = runId
            self.type = type
            self.status = status
            self.stepDetails = stepDetails
            self.usage = usage
            self.lastError = lastError
            self.expiredAt = expiredAt
            self.cancelledAt = cancelledAt
            self.failedAt = failedAt
            self.completedAt = completedAt
            self.metadata = metadata
        }
    }
}

extension Microsoft.Azure.OpenAI.RunStepObject.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.RunStepObject.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "message_creation": .messageCreation
            case "tool_calls": .toolCalls
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .messageCreation: "message_creation"
        case .toolCalls: "tool_calls"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.RunStepObject.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "cancelled": .cancelled
            case "failed": .failed
            case "completed": .completed
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .cancelled: "cancelled"
        case .failed: "failed"
        case .completed: "completed"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.RunStepObject.StepDetails {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("message_creation") {
                    return .runStepDetailsMessageCreationObject(try Microsoft.Azure.OpenAI.RunStepDetailsMessageCreationObject.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tool_calls") { return .runStepDetailsToolCallsObject(try Microsoft.Azure.OpenAI.RunStepDetailsToolCallsObject.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .runStepDetailsMessageCreationObject(let value): try Microsoft.Azure.OpenAI.RunStepDetailsMessageCreationObject.coder.json(value)
                case .runStepDetailsToolCallsObject(let value): try Microsoft.Azure.OpenAI.RunStepDetailsToolCallsObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.RunStepObject {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadRunStep = "thread.run.step"
    }
}

extension Microsoft.Azure.OpenAI.RunStepObject {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case messageCreation
        case toolCalls
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.RunStepObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case cancelled
        case failed
        case completed
        case expired
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.RunStepObject {
    public enum StepDetails: Hashable, Sendable, JSON.Coded {
        indirect case runStepDetailsMessageCreationObject(Microsoft.Azure.OpenAI.RunStepDetailsMessageCreationObject)
        indirect case runStepDetailsToolCallsObject(Microsoft.Azure.OpenAI.RunStepDetailsToolCallsObject)
        case other(JSON)
    }
}
