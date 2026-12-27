import JSON
import JSON_Macros

extension Microsoft.Azure.OpenAI.Failure.Refusal {
    @Coded(keys: .snake, nulls: .omitted)
    struct Envelope: Hashable, Sendable, JSON.Coded {
        var error: Microsoft.Azure.OpenAI.ErrorDetail
    }
}
