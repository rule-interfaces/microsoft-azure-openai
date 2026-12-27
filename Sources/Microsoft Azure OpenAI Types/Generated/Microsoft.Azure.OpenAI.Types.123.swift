public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeInterpreterTool: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.CodeInterpreterTool.TypeValue
        public var container: Microsoft.Azure.OpenAI.CodeInterpreterTool.Container

        public init(container: Microsoft.Azure.OpenAI.CodeInterpreterTool.Container) {
            self.container = container
            self.type = .codeInterpreter
        }

        private init(type: Microsoft.Azure.OpenAI.CodeInterpreterTool.TypeValue, container: Microsoft.Azure.OpenAI.CodeInterpreterTool.Container) {
            self.type = type
            self.container = container
        }
    }
}

extension Microsoft.Azure.OpenAI.CodeInterpreterTool.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.CodeInterpreterTool.Container {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("auto") { return .autoCodeInterpreterToolParam(try Microsoft.Azure.OpenAI.AutoCodeInterpreterToolParam.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .autoCodeInterpreterToolParam(let value): try Microsoft.Azure.OpenAI.AutoCodeInterpreterToolParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.CodeInterpreterTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeInterpreter = "code_interpreter"
    }
}

extension Microsoft.Azure.OpenAI.CodeInterpreterTool {
    public enum Container: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case autoCodeInterpreterToolParam(Microsoft.Azure.OpenAI.AutoCodeInterpreterToolParam)
        case other(JSON)
    }
}
