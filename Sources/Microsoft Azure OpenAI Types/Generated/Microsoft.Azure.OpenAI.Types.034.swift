public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuneMethod: Hashable, Sendable, JSON.Coded {
        public var type: Microsoft.Azure.OpenAI.FineTuneMethod.TypeValue
        public var supervised: Microsoft.Azure.OpenAI.FineTuneSupervisedMethod?
        public var dpo: Microsoft.Azure.OpenAI.FineTuneDPOMethod?
        public var reinforcement: Microsoft.Azure.OpenAI.FineTuneReinforcementMethod?

        public init(
            type: Microsoft.Azure.OpenAI.FineTuneMethod.TypeValue,
            supervised: Microsoft.Azure.OpenAI.FineTuneSupervisedMethod? = nil,
            dpo: Microsoft.Azure.OpenAI.FineTuneDPOMethod? = nil,
            reinforcement: Microsoft.Azure.OpenAI.FineTuneReinforcementMethod? = nil
        ) {
            self.type = type
            self.supervised = supervised
            self.dpo = dpo
            self.reinforcement = reinforcement
        }
    }
}

extension Microsoft.Azure.OpenAI.FineTuneMethod.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "supervised": .supervised
            case "dpo": .dpo
            case "reinforcement": .reinforcement
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .supervised: "supervised"
        case .dpo: "dpo"
        case .reinforcement: "reinforcement"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.FineTuneMethod {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case supervised
        case dpo
        case reinforcement
        case other(String)
    }
}
