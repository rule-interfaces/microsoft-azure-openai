public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEvalResponsesRunDataSourceSamplingParamsText: Hashable, Sendable, JSON.Coded {
        public var format: Microsoft.Azure.OpenAI.TextResponseFormatConfiguration?

        public init(format: Microsoft.Azure.OpenAI.TextResponseFormatConfiguration? = nil) {
            self.format = format
        }
    }
}
