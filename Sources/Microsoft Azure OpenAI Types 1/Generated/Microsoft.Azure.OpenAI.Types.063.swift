public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompoundFilter: Hashable, Sendable, JSON.Coded {
        public var type: Microsoft.Azure.OpenAI.CompoundFilter.TypeValue
        public var filters: [Microsoft.Azure.OpenAI.ComparisonFilter]

        public init(type: Microsoft.Azure.OpenAI.CompoundFilter.TypeValue, filters: [Microsoft.Azure.OpenAI.ComparisonFilter]) {
            self.type = type
            self.filters = filters
        }
    }
}

extension Microsoft.Azure.OpenAI.CompoundFilter.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "and": .and
            case "or": .or
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "and"
        case .or: "or"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.CompoundFilter {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}
