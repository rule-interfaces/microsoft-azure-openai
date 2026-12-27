public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateThreadRequestToolResourcesFileSearchVectorStoresChunkingStrategyAuto: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesFileSearchVectorStoresChunkingStrategyAuto.TypeValue

        public init() {
            self.type = .auto
        }

        private init(type: Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesFileSearchVectorStoresChunkingStrategyAuto.TypeValue) {
            self.type = type
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesFileSearchVectorStoresChunkingStrategyAuto.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesFileSearchVectorStoresChunkingStrategyAuto {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case auto
    }
}
