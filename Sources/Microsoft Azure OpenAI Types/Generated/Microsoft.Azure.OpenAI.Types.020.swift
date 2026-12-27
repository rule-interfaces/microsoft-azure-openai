public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEvalJsonlRunDataSource: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.CreateEvalJsonlRunDataSource.TypeValue
        public var source: Microsoft.Azure.OpenAI.CreateEvalJsonlRunDataSource.Source

        public init(source: Microsoft.Azure.OpenAI.CreateEvalJsonlRunDataSource.Source) {
            self.source = source
            self.type = .jsonl
        }

        private init(type: Microsoft.Azure.OpenAI.CreateEvalJsonlRunDataSource.TypeValue, source: Microsoft.Azure.OpenAI.CreateEvalJsonlRunDataSource.Source) {
            self.type = type
            self.source = source
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateEvalJsonlRunDataSource.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.CreateEvalJsonlRunDataSource.Source {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("file_content") { return .evalJsonlFileContentSource(try Microsoft.Azure.OpenAI.EvalJsonlFileContentSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_id") { return .evalJsonlFileIdSource(try Microsoft.Azure.OpenAI.EvalJsonlFileIdSource.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .evalJsonlFileContentSource(let value): try Microsoft.Azure.OpenAI.EvalJsonlFileContentSource.coder.json(value)
                case .evalJsonlFileIdSource(let value): try Microsoft.Azure.OpenAI.EvalJsonlFileIdSource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.CreateEvalJsonlRunDataSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonl
    }
}

extension Microsoft.Azure.OpenAI.CreateEvalJsonlRunDataSource {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case evalJsonlFileContentSource(Microsoft.Azure.OpenAI.EvalJsonlFileContentSource)
        indirect case evalJsonlFileIdSource(Microsoft.Azure.OpenAI.EvalJsonlFileIdSource)
        case other(JSON)
    }
}
