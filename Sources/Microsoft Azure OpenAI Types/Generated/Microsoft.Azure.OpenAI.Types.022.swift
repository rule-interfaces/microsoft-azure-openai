public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEvalResponsesRunDataSource: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSource.TypeValue
        public var source: Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSource.Source
        public var inputMessages: Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSource.InputMessages?
        public var samplingParams: Microsoft.Azure.OpenAI.ResponsesSamplingParams?
        public var model: String?

        public init(
            source: Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSource.Source,
            inputMessages: Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSource.InputMessages? = nil,
            samplingParams: Microsoft.Azure.OpenAI.ResponsesSamplingParams? = nil,
            model: String? = nil
        ) {
            self.source = source
            self.inputMessages = inputMessages
            self.samplingParams = samplingParams
            self.model = model
            self.type = .responses
        }

        private init(
            type: Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSource.TypeValue,
            source: Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSource.Source,
            inputMessages: Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSource.InputMessages?,
            samplingParams: Microsoft.Azure.OpenAI.ResponsesSamplingParams?,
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

extension Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSource.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSource.InputMessages {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("template") {
                    return .createEvalResponsesRunDataSourceInputMessagesTemplate(try Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSourceInputMessagesTemplate.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("item_reference") {
                    return .createEvalResponsesRunDataSourceInputMessagesItemReference(try Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSourceInputMessagesItemReference.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createEvalResponsesRunDataSourceInputMessagesTemplate(let value): try Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSourceInputMessagesTemplate.coder.json(value)
                case .createEvalResponsesRunDataSourceInputMessagesItemReference(let value): try Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSourceInputMessagesItemReference.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSource.Source {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("file_content") { return .evalJsonlFileContentSource(try Microsoft.Azure.OpenAI.EvalJsonlFileContentSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_id") { return .evalJsonlFileIdSource(try Microsoft.Azure.OpenAI.EvalJsonlFileIdSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("responses") { return .evalResponsesSource(try Microsoft.Azure.OpenAI.EvalResponsesSource.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .evalJsonlFileContentSource(let value): try Microsoft.Azure.OpenAI.EvalJsonlFileContentSource.coder.json(value)
                case .evalJsonlFileIdSource(let value): try Microsoft.Azure.OpenAI.EvalJsonlFileIdSource.coder.json(value)
                case .evalResponsesSource(let value): try Microsoft.Azure.OpenAI.EvalResponsesSource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responses
    }
}

extension Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSource {
    public enum InputMessages: Hashable, Sendable, JSON.Coded {
        indirect case createEvalResponsesRunDataSourceInputMessagesTemplate(Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSourceInputMessagesTemplate)
        indirect case createEvalResponsesRunDataSourceInputMessagesItemReference(Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSourceInputMessagesItemReference)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSource {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case evalJsonlFileContentSource(Microsoft.Azure.OpenAI.EvalJsonlFileContentSource)
        indirect case evalJsonlFileIdSource(Microsoft.Azure.OpenAI.EvalJsonlFileIdSource)
        indirect case evalResponsesSource(Microsoft.Azure.OpenAI.EvalResponsesSource)
        case other(JSON)
    }
}
