public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GraderMulti: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.GraderMulti.TypeValue
        public var name: String
        public var graders: Microsoft.Azure.OpenAI.GraderMulti.Graders
        public var calculateOutput: String

        public init(name: String, graders: Microsoft.Azure.OpenAI.GraderMulti.Graders, calculateOutput: String) {
            self.name = name
            self.graders = graders
            self.calculateOutput = calculateOutput
            self.type = .multi
        }

        private init(type: Microsoft.Azure.OpenAI.GraderMulti.TypeValue, name: String, graders: Microsoft.Azure.OpenAI.GraderMulti.Graders, calculateOutput: String) {
            self.type = type
            self.name = name
            self.graders = graders
            self.calculateOutput = calculateOutput
        }
    }
}

extension Microsoft.Azure.OpenAI.GraderMulti.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.GraderMulti.Graders {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("string_check") { return .graderStringCheck(try Microsoft.Azure.OpenAI.GraderStringCheck.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text_similarity") { return .graderTextSimilarity(try Microsoft.Azure.OpenAI.GraderTextSimilarity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("score_model") { return .graderScoreModel(try Microsoft.Azure.OpenAI.GraderScoreModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("endpoint") { return .graderEndpoint(try Microsoft.Azure.OpenAI.GraderEndpoint.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .graderStringCheck(let value): try Microsoft.Azure.OpenAI.GraderStringCheck.coder.json(value)
                case .graderTextSimilarity(let value): try Microsoft.Azure.OpenAI.GraderTextSimilarity.coder.json(value)
                case .graderScoreModel(let value): try Microsoft.Azure.OpenAI.GraderScoreModel.coder.json(value)
                case .graderEndpoint(let value): try Microsoft.Azure.OpenAI.GraderEndpoint.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.GraderMulti {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case multi
    }
}

extension Microsoft.Azure.OpenAI.GraderMulti {
    public enum Graders: Hashable, Sendable, JSON.Coded {
        indirect case graderStringCheck(Microsoft.Azure.OpenAI.GraderStringCheck)
        indirect case graderTextSimilarity(Microsoft.Azure.OpenAI.GraderTextSimilarity)
        indirect case graderScoreModel(Microsoft.Azure.OpenAI.GraderScoreModel)
        indirect case graderEndpoint(Microsoft.Azure.OpenAI.GraderEndpoint)
        case other(JSON)
    }
}
