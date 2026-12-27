public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalGraderScoreModel: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.EvalGraderScoreModel.TypeValue
        public var name: String
        public var model: String
        public var input: [Microsoft.Azure.OpenAI.EvalItem]
        public var samplingParams: Microsoft.Azure.OpenAI.EvalGraderScoreModelSamplingParams?
        public var range: [Double]?
        public var passThreshold: Double?

        public init(
            name: String,
            model: String,
            input: [Microsoft.Azure.OpenAI.EvalItem],
            samplingParams: Microsoft.Azure.OpenAI.EvalGraderScoreModelSamplingParams? = nil,
            range: [Double]? = nil,
            passThreshold: Double? = nil
        ) {
            self.name = name
            self.model = model
            self.input = input
            self.samplingParams = samplingParams
            self.range = range
            self.passThreshold = passThreshold
            self.type = .scoreModel
        }

        private init(
            type: Microsoft.Azure.OpenAI.EvalGraderScoreModel.TypeValue,
            name: String,
            model: String,
            input: [Microsoft.Azure.OpenAI.EvalItem],
            samplingParams: Microsoft.Azure.OpenAI.EvalGraderScoreModelSamplingParams?,
            range: [Double]?,
            passThreshold: Double?
        ) {
            self.type = type
            self.name = name
            self.model = model
            self.input = input
            self.samplingParams = samplingParams
            self.range = range
            self.passThreshold = passThreshold
        }
    }
}

extension Microsoft.Azure.OpenAI.EvalGraderScoreModel.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.EvalGraderScoreModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scoreModel = "score_model"
    }
}
