public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RankingOptions: Hashable, Sendable, JSON.Coded {
        public var ranker: Microsoft.Azure.OpenAI.RankingOptions.Ranker?
        public var scoreThreshold: Double?
        public var hybridSearch: Microsoft.Azure.OpenAI.HybridSearchOptions?

        public init(ranker: Microsoft.Azure.OpenAI.RankingOptions.Ranker? = nil, scoreThreshold: Double? = nil, hybridSearch: Microsoft.Azure.OpenAI.HybridSearchOptions? = nil) {
            self.ranker = ranker
            self.scoreThreshold = scoreThreshold
            self.hybridSearch = hybridSearch
        }
    }
}

extension Microsoft.Azure.OpenAI.RankingOptions.Ranker {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "default-2024-11-15": .default20241115
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .default20241115: "default-2024-11-15"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.RankingOptions {
    public enum Ranker: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case default20241115
        case other(String)
    }
}
