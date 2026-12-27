public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalShellExecAction: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.LocalShellExecAction.TypeValue
        public var command: [String]
        public var env: JSON
        public var timeoutMs: Int64?
        public var workingDirectory: String?
        public var user: String?

        public init(command: [String], env: JSON, timeoutMs: Int64? = nil, workingDirectory: String? = nil, user: String? = nil) {
            self.command = command
            self.env = env
            self.timeoutMs = timeoutMs
            self.workingDirectory = workingDirectory
            self.user = user
            self.type = .exec
        }

        private init(type: Microsoft.Azure.OpenAI.LocalShellExecAction.TypeValue, command: [String], env: JSON, timeoutMs: Int64?, workingDirectory: String?, user: String?) {
            self.type = type
            self.command = command
            self.env = env
            self.timeoutMs = timeoutMs
            self.workingDirectory = workingDirectory
            self.user = user
        }
    }
}

extension Microsoft.Azure.OpenAI.LocalShellExecAction.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.LocalShellExecAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exec
    }
}
