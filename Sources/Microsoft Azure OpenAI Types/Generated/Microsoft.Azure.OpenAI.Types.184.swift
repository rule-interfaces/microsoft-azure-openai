public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionShellCallOutputContent: Hashable, Sendable, JSON.Coded {
        public var stdout: String
        public var stderr: String
        public var outcome: Microsoft.Azure.OpenAI.FunctionShellCallOutputOutcome
        public var createdBy: String?

        public init(stdout: String, stderr: String, outcome: Microsoft.Azure.OpenAI.FunctionShellCallOutputOutcome, createdBy: String? = nil) {
            self.stdout = stdout
            self.stderr = stderr
            self.outcome = outcome
            self.createdBy = createdBy
        }
    }
}
