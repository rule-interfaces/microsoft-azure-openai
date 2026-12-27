public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalGraderStringCheck: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.EvalGraderStringCheck.TypeValue
        public var name: String
        public var input: String
        public var reference: String
        public var operation: Microsoft.Azure.OpenAI.EvalGraderStringCheck.Operation

        public init(name: String, input: String, reference: String, operation: Microsoft.Azure.OpenAI.EvalGraderStringCheck.Operation) {
            self.name = name
            self.input = input
            self.reference = reference
            self.operation = operation
            self.type = .stringCheck
        }

        private init(type: Microsoft.Azure.OpenAI.EvalGraderStringCheck.TypeValue, name: String, input: String, reference: String, operation: Microsoft.Azure.OpenAI.EvalGraderStringCheck.Operation) {
            self.type = type
            self.name = name
            self.input = input
            self.reference = reference
            self.operation = operation
        }
    }
}

extension Microsoft.Azure.OpenAI.EvalGraderStringCheck.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.EvalGraderStringCheck.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ne": .ne
            case "like": .like
            case "ilike": .ilike
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ne: "ne"
        case .like: "like"
        case .ilike: "ilike"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.EvalGraderStringCheck {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stringCheck = "string_check"
    }
}

extension Microsoft.Azure.OpenAI.EvalGraderStringCheck {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ne
        case like
        case ilike
        case other(String)
    }
}
