public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateThreadRequestToolResourcesFileSearchVectorStoresChunkingStrategyStaticStatic: Hashable, Sendable, JSON.Coded {
        public var maxChunkSizeTokens: Int64
        public var chunkOverlapTokens: Int64

        public init(maxChunkSizeTokens: Int64, chunkOverlapTokens: Int64) {
            self.maxChunkSizeTokens = maxChunkSizeTokens
            self.chunkOverlapTokens = chunkOverlapTokens
        }
    }
}
