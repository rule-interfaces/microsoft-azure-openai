public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentFilterDetectionResult: Hashable, Sendable, JSON.Coded {
        public var filtered: Bool
        public var detected: Bool

        public init(filtered: Bool, detected: Bool) {
            self.filtered = filtered
            self.detected = detected
        }
    }
}
