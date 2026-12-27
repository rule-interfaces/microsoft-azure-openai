public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types
public import Microsoft_Azure_OpenAI_Types_1

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Run: Run.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Run.Request.Create
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.RunGraderResponse
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Run: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Run.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "fine_tuning/alpha/graders/run"
        HTTP.Body.json(MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Run.Request.Create.self)
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Run {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Run.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var grader: MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Run.Request.Create.Grader
        public var modelSample: String
        public var item: JSON?

        public init(grader: MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Run.Request.Create.Grader, modelSample: String, item: JSON? = nil) {
            self.grader = grader
            self.modelSample = modelSample
            self.item = item
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Run.Request.Create.Grader {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("string_check") { return .graderStringCheck(try Microsoft.Azure.OpenAI.GraderStringCheck.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text_similarity") { return .graderTextSimilarity(try Microsoft.Azure.OpenAI.GraderTextSimilarity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("score_model") { return .graderScoreModel(try Microsoft.Azure.OpenAI.GraderScoreModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("multi") { return .graderMulti(try Microsoft.Azure.OpenAI.GraderMulti.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("python") { return .graderPython(try Microsoft.Azure.OpenAI.GraderPython.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("endpoint") { return .graderEndpoint(try Microsoft.Azure.OpenAI.GraderEndpoint.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .graderStringCheck(let value): try Microsoft.Azure.OpenAI.GraderStringCheck.coder.json(value)
                case .graderTextSimilarity(let value): try Microsoft.Azure.OpenAI.GraderTextSimilarity.coder.json(value)
                case .graderPython(let value): try Microsoft.Azure.OpenAI.GraderPython.coder.json(value)
                case .graderScoreModel(let value): try Microsoft.Azure.OpenAI.GraderScoreModel.coder.json(value)
                case .graderMulti(let value): try Microsoft.Azure.OpenAI.GraderMulti.coder.json(value)
                case .graderEndpoint(let value): try Microsoft.Azure.OpenAI.GraderEndpoint.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Run.Request.Create {
    public enum Grader: Hashable, Sendable, JSON.Coded {
        indirect case graderStringCheck(Microsoft.Azure.OpenAI.GraderStringCheck)
        indirect case graderTextSimilarity(Microsoft.Azure.OpenAI.GraderTextSimilarity)
        indirect case graderPython(Microsoft.Azure.OpenAI.GraderPython)
        indirect case graderScoreModel(Microsoft.Azure.OpenAI.GraderScoreModel)
        indirect case graderMulti(Microsoft.Azure.OpenAI.GraderMulti)
        indirect case graderEndpoint(Microsoft.Azure.OpenAI.GraderEndpoint)
        case other(JSON)
    }
}
