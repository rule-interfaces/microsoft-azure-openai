public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedding: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public var embedding: [Double]
        public let object: Microsoft.Azure.OpenAI.Embedding.Object

        public init(index: Int64, embedding: [Double]) {
            self.index = index
            self.embedding = embedding
            self.object = .embedding
        }

        private init(index: Int64, embedding: [Double], object: Microsoft.Azure.OpenAI.Embedding.Object) {
            self.index = index
            self.embedding = embedding
            self.object = object
        }
    }
}

extension Microsoft.Azure.OpenAI.Embedding.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.Embedding {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case embedding
    }
}
