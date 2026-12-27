public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStoreSearchRequestRankingOptions: Hashable, Sendable, JSON.Coded {
        public var ranker: Microsoft.Azure.OpenAI.VectorStoreSearchRequestRankingOptions.Ranker?
        public var scoreThreshold: Double?

        public init(ranker: Microsoft.Azure.OpenAI.VectorStoreSearchRequestRankingOptions.Ranker? = nil, scoreThreshold: Double? = nil) {
            self.ranker = ranker
            self.scoreThreshold = scoreThreshold
        }
    }
}

extension Microsoft.Azure.OpenAI.VectorStoreSearchRequestRankingOptions.Ranker {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "auto": .auto
            case "default-2024-11-15": .default20241115
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .auto: "auto"
        case .default20241115: "default-2024-11-15"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.VectorStoreSearchRequestRankingOptions {
    public enum Ranker: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case auto
        case default20241115
        case other(String)
    }
}
