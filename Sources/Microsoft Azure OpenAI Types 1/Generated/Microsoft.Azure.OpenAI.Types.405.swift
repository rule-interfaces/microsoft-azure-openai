public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateThreadRequestToolResourcesFileSearchVectorStoresChunkingStrategyStatic: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesFileSearchVectorStoresChunkingStrategyStatic.TypeValue
        public var `static`: Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesFileSearchVectorStoresChunkingStrategyStaticStatic

        public init(static: Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesFileSearchVectorStoresChunkingStrategyStaticStatic) {
            self.`static` = `static`
            self.type = .`static`
        }

        private init(
            type: Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesFileSearchVectorStoresChunkingStrategyStatic.TypeValue,
            static: Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesFileSearchVectorStoresChunkingStrategyStaticStatic
        ) {
            self.type = type
            self.`static` = `static`
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesFileSearchVectorStoresChunkingStrategyStatic.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesFileSearchVectorStoresChunkingStrategyStatic {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `static`
    }
}
