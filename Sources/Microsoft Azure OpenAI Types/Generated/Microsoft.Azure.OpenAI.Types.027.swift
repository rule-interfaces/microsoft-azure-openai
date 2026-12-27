public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Eval: Hashable, Sendable, JSON.Coded {
        public let object: Microsoft.Azure.OpenAI.Eval.Object
        public var id: String
        public var name: String
        public var dataSourceConfig: Microsoft.Azure.OpenAI.Eval.DataSourceConfig
        public var testingCriteria: [Microsoft.Azure.OpenAI.Eval.TestingCriteria]
        public var createdAt: Int64
        public var metadata: JSON?

        public init(
            id: String,
            name: String,
            dataSourceConfig: Microsoft.Azure.OpenAI.Eval.DataSourceConfig,
            testingCriteria: [Microsoft.Azure.OpenAI.Eval.TestingCriteria],
            createdAt: Int64,
            metadata: JSON? = nil
        ) {
            self.id = id
            self.name = name
            self.dataSourceConfig = dataSourceConfig
            self.testingCriteria = testingCriteria
            self.createdAt = createdAt
            self.metadata = metadata
            self.object = .eval
        }

        private init(
            object: Microsoft.Azure.OpenAI.Eval.Object,
            id: String,
            name: String,
            dataSourceConfig: Microsoft.Azure.OpenAI.Eval.DataSourceConfig,
            testingCriteria: [Microsoft.Azure.OpenAI.Eval.TestingCriteria],
            createdAt: Int64,
            metadata: JSON?
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.dataSourceConfig = dataSourceConfig
            self.testingCriteria = testingCriteria
            self.createdAt = createdAt
            self.metadata = metadata
        }
    }
}

extension Microsoft.Azure.OpenAI.Eval.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.Eval.DataSourceConfig {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("custom") { return .evalCustomDataSourceConfig(try Microsoft.Azure.OpenAI.EvalCustomDataSourceConfig.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("logs") { return .evalLogsDataSourceConfig(try Microsoft.Azure.OpenAI.EvalLogsDataSourceConfig.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("stored_completions") {
                    return .evalStoredCompletionsDataSourceConfig(try Microsoft.Azure.OpenAI.EvalStoredCompletionsDataSourceConfig.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .evalCustomDataSourceConfig(let value): try Microsoft.Azure.OpenAI.EvalCustomDataSourceConfig.coder.json(value)
                case .evalLogsDataSourceConfig(let value): try Microsoft.Azure.OpenAI.EvalLogsDataSourceConfig.coder.json(value)
                case .evalStoredCompletionsDataSourceConfig(let value): try Microsoft.Azure.OpenAI.EvalStoredCompletionsDataSourceConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.Eval.TestingCriteria {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("label_model") { return .createEvalLabelModelGrader(try Microsoft.Azure.OpenAI.CreateEvalLabelModelGrader.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text_similarity") { return .evalGraderTextSimilarity(try Microsoft.Azure.OpenAI.EvalGraderTextSimilarity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("string_check") { return .evalGraderStringCheck(try Microsoft.Azure.OpenAI.EvalGraderStringCheck.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("score_model") { return .evalGraderScoreModel(try Microsoft.Azure.OpenAI.EvalGraderScoreModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("python") { return .evalGraderPython(try Microsoft.Azure.OpenAI.EvalGraderPython.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("endpoint") { return .evalGraderEndpoint(try Microsoft.Azure.OpenAI.EvalGraderEndpoint.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createEvalLabelModelGrader(let value): try Microsoft.Azure.OpenAI.CreateEvalLabelModelGrader.coder.json(value)
                case .evalGraderStringCheck(let value): try Microsoft.Azure.OpenAI.EvalGraderStringCheck.coder.json(value)
                case .evalGraderTextSimilarity(let value): try Microsoft.Azure.OpenAI.EvalGraderTextSimilarity.coder.json(value)
                case .evalGraderPython(let value): try Microsoft.Azure.OpenAI.EvalGraderPython.coder.json(value)
                case .evalGraderScoreModel(let value): try Microsoft.Azure.OpenAI.EvalGraderScoreModel.coder.json(value)
                case .evalGraderEndpoint(let value): try Microsoft.Azure.OpenAI.EvalGraderEndpoint.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.Eval {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eval
    }
}

extension Microsoft.Azure.OpenAI.Eval {
    public enum DataSourceConfig: Hashable, Sendable, JSON.Coded {
        indirect case evalCustomDataSourceConfig(Microsoft.Azure.OpenAI.EvalCustomDataSourceConfig)
        indirect case evalLogsDataSourceConfig(Microsoft.Azure.OpenAI.EvalLogsDataSourceConfig)
        indirect case evalStoredCompletionsDataSourceConfig(Microsoft.Azure.OpenAI.EvalStoredCompletionsDataSourceConfig)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.Eval {
    public enum TestingCriteria: Hashable, Sendable, JSON.Coded {
        indirect case createEvalLabelModelGrader(Microsoft.Azure.OpenAI.CreateEvalLabelModelGrader)
        indirect case evalGraderStringCheck(Microsoft.Azure.OpenAI.EvalGraderStringCheck)
        indirect case evalGraderTextSimilarity(Microsoft.Azure.OpenAI.EvalGraderTextSimilarity)
        indirect case evalGraderPython(Microsoft.Azure.OpenAI.EvalGraderPython)
        indirect case evalGraderScoreModel(Microsoft.Azure.OpenAI.EvalGraderScoreModel)
        indirect case evalGraderEndpoint(Microsoft.Azure.OpenAI.EvalGraderEndpoint)
        case other(JSON)
    }
}
