public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuningJobEvent: Hashable, Sendable, JSON.Coded {
        public let object: Microsoft.Azure.OpenAI.FineTuningJobEvent.Object
        public var id: String
        public var createdAt: Int64
        public var level: Microsoft.Azure.OpenAI.FineTuningJobEvent.Level
        public var message: String
        public var type: Microsoft.Azure.OpenAI.FineTuningJobEvent.TypeValue?
        public var data: JSON?

        public init(
            id: String,
            createdAt: Int64,
            level: Microsoft.Azure.OpenAI.FineTuningJobEvent.Level,
            message: String,
            type: Microsoft.Azure.OpenAI.FineTuningJobEvent.TypeValue? = nil,
            data: JSON? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.level = level
            self.message = message
            self.type = type
            self.data = data
            self.object = .fineTuningJobEvent
        }

        private init(
            object: Microsoft.Azure.OpenAI.FineTuningJobEvent.Object,
            id: String,
            createdAt: Int64,
            level: Microsoft.Azure.OpenAI.FineTuningJobEvent.Level,
            message: String,
            type: Microsoft.Azure.OpenAI.FineTuningJobEvent.TypeValue?,
            data: JSON?
        ) {
            self.object = object
            self.id = id
            self.createdAt = createdAt
            self.level = level
            self.message = message
            self.type = type
            self.data = data
        }
    }
}

extension Microsoft.Azure.OpenAI.FineTuningJobEvent.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.FineTuningJobEvent.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "info": .info
            case "warn": .warn
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .info: "info"
        case .warn: "warn"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.FineTuningJobEvent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "message": .message
            case "metrics": .metrics
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .message: "message"
        case .metrics: "metrics"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.FineTuningJobEvent {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fineTuningJobEvent = "fine_tuning.job.event"
    }
}

extension Microsoft.Azure.OpenAI.FineTuningJobEvent {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case warn
        case error
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.FineTuningJobEvent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case message
        case metrics
        case other(String)
    }
}
