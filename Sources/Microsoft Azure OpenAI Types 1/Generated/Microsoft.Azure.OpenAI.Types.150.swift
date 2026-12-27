public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalShellToolParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.LocalShellToolParam.TypeValue

        public init() {
            self.type = .localShell
        }

        private init(type: Microsoft.Azure.OpenAI.LocalShellToolParam.TypeValue) {
            self.type = type
        }
    }
}

extension Microsoft.Azure.OpenAI.LocalShellToolParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.LocalShellToolParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case localShell = "local_shell"
    }
}
