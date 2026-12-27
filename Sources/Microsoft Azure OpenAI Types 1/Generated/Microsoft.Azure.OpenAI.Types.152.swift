public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerTool: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ComputerTool.TypeValue

        public init() {
            self.type = .computer
        }

        private init(type: Microsoft.Azure.OpenAI.ComputerTool.TypeValue) {
            self.type = type
        }
    }
}

extension Microsoft.Azure.OpenAI.ComputerTool.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ComputerTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computer
    }
}
