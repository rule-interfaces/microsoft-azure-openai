public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEmbeddingResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Microsoft.Azure.OpenAI.Embedding]
        public var model: String
        public let object: Microsoft.Azure.OpenAI.CreateEmbeddingResponse.Object
        public var usage: Microsoft.Azure.OpenAI.CreateEmbeddingResponseUsage

        public init(data: [Microsoft.Azure.OpenAI.Embedding], model: String, usage: Microsoft.Azure.OpenAI.CreateEmbeddingResponseUsage) {
            self.data = data
            self.model = model
            self.usage = usage
            self.object = .list
        }

        private init(
            data: [Microsoft.Azure.OpenAI.Embedding],
            model: String,
            object: Microsoft.Azure.OpenAI.CreateEmbeddingResponse.Object,
            usage: Microsoft.Azure.OpenAI.CreateEmbeddingResponseUsage
        ) {
            self.data = data
            self.model = model
            self.object = object
            self.usage = usage
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateEmbeddingResponse.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.CreateEmbeddingResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
