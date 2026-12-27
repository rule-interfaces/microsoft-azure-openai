public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuneReinforcementHyperparameters: Hashable, Sendable, JSON.Coded {
        public var batchSize: Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters.BatchSize?
        public var learningRateMultiplier: Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters.LearningRateMultiplier?
        public var nEpochs: Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters.NEpochs?
        public var reasoningEffort: Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters.ReasoningEffort?
        public var computeMultiplier: Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters.ComputeMultiplier?
        public var evalInterval: Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters.EvalInterval?
        public var evalSamples: Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters.EvalSamples?

        public init(
            batchSize: Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters.BatchSize? = nil,
            learningRateMultiplier: Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters.LearningRateMultiplier? = nil,
            nEpochs: Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters.NEpochs? = nil,
            reasoningEffort: Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters.ReasoningEffort? = nil,
            computeMultiplier: Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters.ComputeMultiplier? = nil,
            evalInterval: Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters.EvalInterval? = nil,
            evalSamples: Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters.EvalSamples? = nil
        ) {
            self.batchSize = batchSize
            self.learningRateMultiplier = learningRateMultiplier
            self.nEpochs = nEpochs
            self.reasoningEffort = reasoningEffort
            self.computeMultiplier = computeMultiplier
            self.evalInterval = evalInterval
            self.evalSamples = evalSamples
        }
    }
}

extension Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters.BatchSize {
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

extension Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters.LearningRateMultiplier {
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

extension Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters.NEpochs {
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

extension Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters.ReasoningEffort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters.ComputeMultiplier {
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

extension Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters.EvalInterval {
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

extension Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters.EvalSamples {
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

extension Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters {
    public enum BatchSize: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters {
    public enum LearningRateMultiplier: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters {
    public enum NEpochs: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters {
    public enum ReasoningEffort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case low
        case medium
        case high
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters {
    public enum ComputeMultiplier: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters {
    public enum EvalInterval: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters {
    public enum EvalSamples: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}
