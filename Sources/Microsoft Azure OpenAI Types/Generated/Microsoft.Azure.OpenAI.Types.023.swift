public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalRun: Hashable, Sendable, JSON.Coded {
        public let object: Microsoft.Azure.OpenAI.EvalRun.Object
        public var id: String
        public var evalId: String
        public var status: String
        public var model: String
        public var name: String
        public var createdAt: Int64
        public var reportUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var resultCounts: Microsoft.Azure.OpenAI.EvalRunResultCounts
        public var perTestingCriteriaResults: [Microsoft.Azure.OpenAI.EvalRunPerTestingCriteriaResults]
        public var dataSource: Microsoft.Azure.OpenAI.EvalRun.DataSource
        public var perModelUsage: [Microsoft.Azure.OpenAI.EvalRunPerModelUsage]?
        public var metadata: JSON?
        public var error: Microsoft.Azure.OpenAI.EvalApiError?

        public init(
            id: String,
            evalId: String,
            status: String,
            model: String,
            name: String,
            createdAt: Int64,
            reportUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            resultCounts: Microsoft.Azure.OpenAI.EvalRunResultCounts,
            perTestingCriteriaResults: [Microsoft.Azure.OpenAI.EvalRunPerTestingCriteriaResults],
            dataSource: Microsoft.Azure.OpenAI.EvalRun.DataSource,
            perModelUsage: [Microsoft.Azure.OpenAI.EvalRunPerModelUsage]? = nil,
            metadata: JSON? = nil,
            error: Microsoft.Azure.OpenAI.EvalApiError? = nil
        ) {
            self.id = id
            self.evalId = evalId
            self.status = status
            self.model = model
            self.name = name
            self.createdAt = createdAt
            self.reportUrl = reportUrl
            self.resultCounts = resultCounts
            self.perTestingCriteriaResults = perTestingCriteriaResults
            self.dataSource = dataSource
            self.perModelUsage = perModelUsage
            self.metadata = metadata
            self.error = error
            self.object = .evalRun
        }

        private init(
            object: Microsoft.Azure.OpenAI.EvalRun.Object,
            id: String,
            evalId: String,
            status: String,
            model: String,
            name: String,
            createdAt: Int64,
            reportUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            resultCounts: Microsoft.Azure.OpenAI.EvalRunResultCounts,
            perTestingCriteriaResults: [Microsoft.Azure.OpenAI.EvalRunPerTestingCriteriaResults],
            dataSource: Microsoft.Azure.OpenAI.EvalRun.DataSource,
            perModelUsage: [Microsoft.Azure.OpenAI.EvalRunPerModelUsage]?,
            metadata: JSON?,
            error: Microsoft.Azure.OpenAI.EvalApiError?
        ) {
            self.object = object
            self.id = id
            self.evalId = evalId
            self.status = status
            self.model = model
            self.name = name
            self.createdAt = createdAt
            self.reportUrl = reportUrl
            self.resultCounts = resultCounts
            self.perTestingCriteriaResults = perTestingCriteriaResults
            self.dataSource = dataSource
            self.perModelUsage = perModelUsage
            self.metadata = metadata
            self.error = error
        }
    }
}

extension Microsoft.Azure.OpenAI.EvalRun.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.EvalRun.DataSource {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("jsonl") { return .createEvalJsonlRunDataSource(try Microsoft.Azure.OpenAI.CreateEvalJsonlRunDataSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("completions") {
                    return .createEvalCompletionsRunDataSource(try Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSource.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("responses") {
                    return .createEvalResponsesRunDataSource(try Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSource.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createEvalJsonlRunDataSource(let value): try Microsoft.Azure.OpenAI.CreateEvalJsonlRunDataSource.coder.json(value)
                case .createEvalCompletionsRunDataSource(let value): try Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSource.coder.json(value)
                case .createEvalResponsesRunDataSource(let value): try Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.EvalRun {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case evalRun = "eval.run"
    }
}

extension Microsoft.Azure.OpenAI.EvalRun {
    public enum DataSource: Hashable, Sendable, JSON.Coded {
        indirect case createEvalJsonlRunDataSource(Microsoft.Azure.OpenAI.CreateEvalJsonlRunDataSource)
        indirect case createEvalCompletionsRunDataSource(Microsoft.Azure.OpenAI.CreateEvalCompletionsRunDataSource)
        indirect case createEvalResponsesRunDataSource(Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSource)
        case other(JSON)
    }
}
