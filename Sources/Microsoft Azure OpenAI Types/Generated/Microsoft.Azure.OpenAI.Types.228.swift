public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsToolCallsCodeObjectCodeInterpreter: Hashable, Sendable, JSON.Coded {
        public var input: String
        public var outputs: [Microsoft.Azure.OpenAI.RunStepDetailsToolCallsCodeObjectCodeInterpreter.Outputs]

        public init(input: String, outputs: [Microsoft.Azure.OpenAI.RunStepDetailsToolCallsCodeObjectCodeInterpreter.Outputs]) {
            self.input = input
            self.outputs = outputs
        }
    }
}

extension Microsoft.Azure.OpenAI.RunStepDetailsToolCallsCodeObjectCodeInterpreter.Outputs {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("logs") {
                    return .runStepDetailsToolCallsCodeOutputLogsObject(try Microsoft.Azure.OpenAI.RunStepDetailsToolCallsCodeOutputLogsObject.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("image") {
                    return .runStepDetailsToolCallsCodeOutputImageObject(try Microsoft.Azure.OpenAI.RunStepDetailsToolCallsCodeOutputImageObject.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .runStepDetailsToolCallsCodeOutputLogsObject(let value): try Microsoft.Azure.OpenAI.RunStepDetailsToolCallsCodeOutputLogsObject.coder.json(value)
                case .runStepDetailsToolCallsCodeOutputImageObject(let value): try Microsoft.Azure.OpenAI.RunStepDetailsToolCallsCodeOutputImageObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.RunStepDetailsToolCallsCodeObjectCodeInterpreter {
    public enum Outputs: Hashable, Sendable, JSON.Coded {
        indirect case runStepDetailsToolCallsCodeOutputLogsObject(Microsoft.Azure.OpenAI.RunStepDetailsToolCallsCodeOutputLogsObject)
        indirect case runStepDetailsToolCallsCodeOutputImageObject(Microsoft.Azure.OpenAI.RunStepDetailsToolCallsCodeOutputImageObject)
        case other(JSON)
    }
}
