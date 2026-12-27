public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionShellCallOutputContentParam: Hashable, Sendable, JSON.Coded {
        public var stdout: String
        public var stderr: String
        public var outcome: Microsoft.Azure.OpenAI.FunctionShellCallOutputOutcomeParam

        public init(stdout: String, stderr: String, outcome: Microsoft.Azure.OpenAI.FunctionShellCallOutputOutcomeParam) {
            self.stdout = stdout
            self.stderr = stderr
            self.outcome = outcome
        }
    }
}
