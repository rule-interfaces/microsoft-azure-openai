public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputItemCustomToolCallOutput: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.InputItemCustomToolCallOutput.TypeValue
        public var callId: String
        public var output: Microsoft.Azure.OpenAI.InputItemCustomToolCallOutput.Output
        public var id: String?

        public init(callId: String, output: Microsoft.Azure.OpenAI.InputItemCustomToolCallOutput.Output, id: String? = nil) {
            self.callId = callId
            self.output = output
            self.id = id
            self.type = .customToolCallOutput
        }

        private init(type: Microsoft.Azure.OpenAI.InputItemCustomToolCallOutput.TypeValue, callId: String, output: Microsoft.Azure.OpenAI.InputItemCustomToolCallOutput.Output, id: String?) {
            self.type = type
            self.callId = callId
            self.output = output
            self.id = id
        }
    }
}

extension Microsoft.Azure.OpenAI.InputItemCustomToolCallOutput.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.InputItemCustomToolCallOutput.Output {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Microsoft.Azure.OpenAI.FunctionAndCustomToolCallOutput.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Microsoft.Azure.OpenAI.FunctionAndCustomToolCallOutput.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.InputItemCustomToolCallOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customToolCallOutput = "custom_tool_call_output"
    }
}

extension Microsoft.Azure.OpenAI.InputItemCustomToolCallOutput {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Microsoft.Azure.OpenAI.FunctionAndCustomToolCallOutput])
        case other(JSON)
    }
}
