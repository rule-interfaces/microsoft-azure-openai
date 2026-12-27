public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OtherChunkingStrategyResponseParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.OtherChunkingStrategyResponseParam.TypeValue

        public init() {
            self.type = .other
        }

        private init(type: Microsoft.Azure.OpenAI.OtherChunkingStrategyResponseParam.TypeValue) {
            self.type = type
        }
    }
}

extension Microsoft.Azure.OpenAI.OtherChunkingStrategyResponseParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.OtherChunkingStrategyResponseParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case other
    }
}
