public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFineTuningJobRequestHyperparameters: Hashable, Sendable, JSON.Coded {
        public var batchSize: Microsoft.Azure.OpenAI.CreateFineTuningJobRequestHyperparameters.BatchSize?
        public var learningRateMultiplier: Microsoft.Azure.OpenAI.CreateFineTuningJobRequestHyperparameters.LearningRateMultiplier?
        public var nEpochs: Microsoft.Azure.OpenAI.CreateFineTuningJobRequestHyperparameters.NEpochs?

        public init(
            batchSize: Microsoft.Azure.OpenAI.CreateFineTuningJobRequestHyperparameters.BatchSize? = nil,
            learningRateMultiplier: Microsoft.Azure.OpenAI.CreateFineTuningJobRequestHyperparameters.LearningRateMultiplier? = nil,
            nEpochs: Microsoft.Azure.OpenAI.CreateFineTuningJobRequestHyperparameters.NEpochs? = nil
        ) {
            self.batchSize = batchSize
            self.learningRateMultiplier = learningRateMultiplier
            self.nEpochs = nEpochs
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateFineTuningJobRequestHyperparameters.BatchSize {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("auto")].contains(json) { return .auto(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auto(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.CreateFineTuningJobRequestHyperparameters.LearningRateMultiplier {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("auto")].contains(json) { return .auto(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auto(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.CreateFineTuningJobRequestHyperparameters.NEpochs {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("auto")].contains(json) { return .auto(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auto(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.CreateFineTuningJobRequestHyperparameters {
    public enum BatchSize: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.CreateFineTuningJobRequestHyperparameters {
    public enum LearningRateMultiplier: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.CreateFineTuningJobRequestHyperparameters {
    public enum NEpochs: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}
