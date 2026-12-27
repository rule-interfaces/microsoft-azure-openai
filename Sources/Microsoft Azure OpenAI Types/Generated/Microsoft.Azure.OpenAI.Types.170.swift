public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaticChunkingStrategyRequestParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.StaticChunkingStrategyRequestParam.TypeValue
        public var `static`: Microsoft.Azure.OpenAI.StaticChunkingStrategy

        public init(static: Microsoft.Azure.OpenAI.StaticChunkingStrategy) {
            self.`static` = `static`
            self.type = .`static`
        }

        private init(type: Microsoft.Azure.OpenAI.StaticChunkingStrategyRequestParam.TypeValue, static: Microsoft.Azure.OpenAI.StaticChunkingStrategy) {
            self.type = type
            self.`static` = `static`
        }
    }
}

extension Microsoft.Azure.OpenAI.StaticChunkingStrategyRequestParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.StaticChunkingStrategyRequestParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `static`
    }
}
