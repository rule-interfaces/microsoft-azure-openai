public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentFilterSeverityResult: Hashable, Sendable, JSON.Coded {
        public var filtered: Bool
        public var severity: Microsoft.Azure.OpenAI.ContentFilterSeverityResult.Severity

        public init(filtered: Bool, severity: Microsoft.Azure.OpenAI.ContentFilterSeverityResult.Severity) {
            self.filtered = filtered
            self.severity = severity
        }
    }
}

extension Microsoft.Azure.OpenAI.ContentFilterSeverityResult.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "safe": .safe
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .safe: "safe"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ContentFilterSeverityResult {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case safe
        case low
        case medium
        case high
        case other(String)
    }
}
