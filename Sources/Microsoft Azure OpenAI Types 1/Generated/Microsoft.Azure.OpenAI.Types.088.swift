public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputItemFunctionCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public let type: Microsoft.Azure.OpenAI.InputItemFunctionCallOutputItemParam.TypeValue
        public var output: Microsoft.Azure.OpenAI.InputItemFunctionCallOutputItemParam.Output
        public var id: String?
        public var status: Microsoft.Azure.OpenAI.InputItemFunctionCallOutputItemParam.Status?

        public init(
            callId: String,
            output: Microsoft.Azure.OpenAI.InputItemFunctionCallOutputItemParam.Output,
            id: String? = nil,
            status: Microsoft.Azure.OpenAI.InputItemFunctionCallOutputItemParam.Status? = nil
        ) {
            self.callId = callId
            self.output = output
            self.id = id
            self.status = status
            self.type = .functionCallOutput
        }

        private init(
            callId: String,
            type: Microsoft.Azure.OpenAI.InputItemFunctionCallOutputItemParam.TypeValue,
            output: Microsoft.Azure.OpenAI.InputItemFunctionCallOutputItemParam.Output,
            id: String?,
            status: Microsoft.Azure.OpenAI.InputItemFunctionCallOutputItemParam.Status?
        ) {
            self.callId = callId
            self.type = type
            self.output = output
            self.id = id
            self.status = status
        }
    }
}

extension Microsoft.Azure.OpenAI.InputItemFunctionCallOutputItemParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.InputItemFunctionCallOutputItemParam.Output.List {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_text") { return .inputTextContentParam(try Microsoft.Azure.OpenAI.InputTextContentParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") {
                    return .inputImageContentParamAutoParam(try Microsoft.Azure.OpenAI.InputImageContentParamAutoParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("input_file") { return .inputFileContentParam(try Microsoft.Azure.OpenAI.InputFileContentParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inputTextContentParam(let value): try Microsoft.Azure.OpenAI.InputTextContentParam.coder.json(value)
                case .inputImageContentParamAutoParam(let value): try Microsoft.Azure.OpenAI.InputImageContentParamAutoParam.coder.json(value)
                case .inputFileContentParam(let value): try Microsoft.Azure.OpenAI.InputFileContentParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.InputItemFunctionCallOutputItemParam.Output {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Microsoft.Azure.OpenAI.InputItemFunctionCallOutputItemParam.Output.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Microsoft.Azure.OpenAI.InputItemFunctionCallOutputItemParam.Output.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.InputItemFunctionCallOutputItemParam.Output {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case inputTextContentParam(Microsoft.Azure.OpenAI.InputTextContentParam)
        indirect case inputImageContentParamAutoParam(Microsoft.Azure.OpenAI.InputImageContentParamAutoParam)
        indirect case inputFileContentParam(Microsoft.Azure.OpenAI.InputFileContentParam)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.InputItemFunctionCallOutputItemParam.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.InputItemFunctionCallOutputItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCallOutput = "function_call_output"
    }
}

extension Microsoft.Azure.OpenAI.InputItemFunctionCallOutputItemParam {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Microsoft.Azure.OpenAI.InputItemFunctionCallOutputItemParam.Output.List])
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.InputItemFunctionCallOutputItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
