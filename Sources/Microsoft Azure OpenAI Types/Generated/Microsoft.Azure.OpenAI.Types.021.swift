public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEvalCompletionsRunDataSource: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSource.TypeValue
        public var source: Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSource.Source
        public var inputMessages: Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSource.InputMessages?
        public var samplingParams: Microsoft.Azure.OpenAI.CompletionsSamplingParams?
        public var model: String?

        public init(
            source: Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSource.Source,
            inputMessages: Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSource.InputMessages? = nil,
            samplingParams: Microsoft.Azure.OpenAI.CompletionsSamplingParams? = nil,
            model: String? = nil
        ) {
            self.source = source
            self.inputMessages = inputMessages
            self.samplingParams = samplingParams
            self.model = model
            self.type = .completions
        }

        private init(
            type: Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSource.TypeValue,
            source: Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSource.Source,
            inputMessages: Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSource.InputMessages?,
            samplingParams: Microsoft.Azure.OpenAI.CompletionsSamplingParams?,
            model: String?
        ) {
            self.type = type
            self.source = source
            self.inputMessages = inputMessages
            self.samplingParams = samplingParams
            self.model = model
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSource.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSource.InputMessages {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("template") {
                    return .createEvalCompletionsRunDataSourceInputMessagesTemplate(try Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSourceInputMessagesTemplate.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("item_reference") {
                    return .createEvalCompletionsRunDataSourceInputMessagesItemReference(
                        try Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSourceInputMessagesItemReference.coder.parse(json: json)
                    )
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createEvalCompletionsRunDataSourceInputMessagesTemplate(let value): try Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSourceInputMessagesTemplate.coder.json(value)
                case .createEvalCompletionsRunDataSourceInputMessagesItemReference(let value): try Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSourceInputMessagesItemReference.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSource.Source {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("file_content") { return .evalJsonlFileContentSource(try Microsoft.Azure.OpenAI.EvalJsonlFileContentSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_id") { return .evalJsonlFileIdSource(try Microsoft.Azure.OpenAI.EvalJsonlFileIdSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("stored_completions") {
                    return .evalStoredCompletionsSource(try Microsoft.Azure.OpenAI.EvalStoredCompletionsSource.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .evalJsonlFileContentSource(let value): try Microsoft.Azure.OpenAI.EvalJsonlFileContentSource.coder.json(value)
                case .evalJsonlFileIdSource(let value): try Microsoft.Azure.OpenAI.EvalJsonlFileIdSource.coder.json(value)
                case .evalStoredCompletionsSource(let value): try Microsoft.Azure.OpenAI.EvalStoredCompletionsSource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case completions
    }
}

extension Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSource {
    public enum InputMessages: Hashable, Sendable, JSON.Coded {
        indirect case createEvalCompletionsRunDataSourceInputMessagesTemplate(Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSourceInputMessagesTemplate)
        indirect case createEvalCompletionsRunDataSourceInputMessagesItemReference(Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSourceInputMessagesItemReference)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSource {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case evalJsonlFileContentSource(Microsoft.Azure.OpenAI.EvalJsonlFileContentSource)
        indirect case evalJsonlFileIdSource(Microsoft.Azure.OpenAI.EvalJsonlFileIdSource)
        indirect case evalStoredCompletionsSource(Microsoft.Azure.OpenAI.EvalStoredCompletionsSource)
        case other(JSON)
    }
}
