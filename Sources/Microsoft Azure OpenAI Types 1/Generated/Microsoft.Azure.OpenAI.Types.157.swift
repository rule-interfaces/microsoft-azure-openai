public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpecificFunctionShellParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.SpecificFunctionShellParam.TypeValue

        public init() {
            self.type = .shell
        }

        private init(type: Microsoft.Azure.OpenAI.SpecificFunctionShellParam.TypeValue) {
            self.type = type
        }
    }
}

extension Microsoft.Azure.OpenAI.SpecificFunctionShellParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.SpecificFunctionShellParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shell
    }
}
