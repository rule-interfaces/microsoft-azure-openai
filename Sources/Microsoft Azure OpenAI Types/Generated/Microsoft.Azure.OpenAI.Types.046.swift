public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseTextParam: Hashable, Sendable, JSON.Coded {
        public var format: Microsoft.Azure.OpenAI.TextResponseFormatConfiguration?
        public var verbosity: Microsoft.Azure.OpenAI.ResponseTextParam.Verbosity?

        public init(format: Microsoft.Azure.OpenAI.TextResponseFormatConfiguration? = nil, verbosity: Microsoft.Azure.OpenAI.ResponseTextParam.Verbosity? = nil) {
            self.format = format
            self.verbosity = verbosity
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseTextParam.Verbosity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseTextParam {
    public enum Verbosity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}
