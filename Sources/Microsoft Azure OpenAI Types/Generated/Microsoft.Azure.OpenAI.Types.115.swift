public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuneReinforcementMethod: Hashable, Sendable, JSON.Coded {
        public var grader: Microsoft.Azure.OpenAI.FineTuneReinforcementMethod.Grader
        public var responseFormat: Microsoft.Azure.OpenAI.ResponseFormatJSONSchemaRequest?
        public var hyperparameters: Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters?

        public init(
            grader: Microsoft.Azure.OpenAI.FineTuneReinforcementMethod.Grader,
            responseFormat: Microsoft.Azure.OpenAI.ResponseFormatJSONSchemaRequest? = nil,
            hyperparameters: Microsoft.Azure.OpenAI.FineTuneReinforcementHyperparameters? = nil
        ) {
            self.grader = grader
            self.responseFormat = responseFormat
            self.hyperparameters = hyperparameters
        }
    }
}

extension Microsoft.Azure.OpenAI.FineTuneReinforcementMethod.Grader {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("string_check") { return .graderStringCheck(try Microsoft.Azure.OpenAI.GraderStringCheck.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text_similarity") { return .graderTextSimilarity(try Microsoft.Azure.OpenAI.GraderTextSimilarity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("score_model") { return .graderScoreModel(try Microsoft.Azure.OpenAI.GraderScoreModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("multi") { return .graderMulti(try Microsoft.Azure.OpenAI.GraderMulti.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("endpoint") { return .graderEndpoint(try Microsoft.Azure.OpenAI.GraderEndpoint.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .graderStringCheck(let value): try Microsoft.Azure.OpenAI.GraderStringCheck.coder.json(value)
                case .graderTextSimilarity(let value): try Microsoft.Azure.OpenAI.GraderTextSimilarity.coder.json(value)
                case .graderScoreModel(let value): try Microsoft.Azure.OpenAI.GraderScoreModel.coder.json(value)
                case .graderMulti(let value): try Microsoft.Azure.OpenAI.GraderMulti.coder.json(value)
                case .graderEndpoint(let value): try Microsoft.Azure.OpenAI.GraderEndpoint.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.FineTuneReinforcementMethod {
    public enum Grader: Hashable, Sendable, JSON.Coded {
        indirect case graderStringCheck(Microsoft.Azure.OpenAI.GraderStringCheck)
        indirect case graderTextSimilarity(Microsoft.Azure.OpenAI.GraderTextSimilarity)
        indirect case graderScoreModel(Microsoft.Azure.OpenAI.GraderScoreModel)
        indirect case graderMulti(Microsoft.Azure.OpenAI.GraderMulti)
        indirect case graderEndpoint(Microsoft.Azure.OpenAI.GraderEndpoint)
        case other(JSON)
    }
}
