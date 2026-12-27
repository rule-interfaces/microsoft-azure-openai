public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum RealtimeTruncation: Hashable, Sendable, JSON.Coded {
        indirect case choice(Microsoft.Azure.OpenAI.RealtimeTruncation.Choice)
        indirect case retentionRatio(Microsoft.Azure.OpenAI.RealtimeTruncation.RetentionRatio)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.RealtimeTruncation.Choice {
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

extension Microsoft.Azure.OpenAI.RealtimeTruncation.RetentionRatio.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.RealtimeTruncation.RetentionRatio {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retentionRatio = "retention_ratio"
    }
}

extension Microsoft.Azure.OpenAI.RealtimeTruncation {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("retention_ratio") { return .retentionRatio(try Microsoft.Azure.OpenAI.RealtimeTruncation.RetentionRatio.coder.parse(json: json)) }
                if json.isString && [.string("auto"), .string("disabled")].contains(json) { return .choice(try Microsoft.Azure.OpenAI.RealtimeTruncation.Choice.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Microsoft.Azure.OpenAI.RealtimeTruncation.Choice.coder.json(value)
                case .retentionRatio(let value): try Microsoft.Azure.OpenAI.RealtimeTruncation.RetentionRatio.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.RealtimeTruncation {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case disabled
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.RealtimeTruncation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionRatio: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.RealtimeTruncation.RetentionRatio.TypeValue
        public var retentionRatio: Double
        public var tokenLimits: Microsoft.Azure.OpenAI.TokenLimits?

        public init(retentionRatio: Double, tokenLimits: Microsoft.Azure.OpenAI.TokenLimits? = nil) {
            self.retentionRatio = retentionRatio
            self.tokenLimits = tokenLimits
            self.type = .retentionRatio
        }

        private init(type: Microsoft.Azure.OpenAI.RealtimeTruncation.RetentionRatio.TypeValue, retentionRatio: Double, tokenLimits: Microsoft.Azure.OpenAI.TokenLimits?) {
            self.type = type
            self.retentionRatio = retentionRatio
            self.tokenLimits = tokenLimits
        }
    }
}
