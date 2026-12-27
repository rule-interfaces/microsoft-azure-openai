public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentTextObjectText: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var annotations: [Microsoft.Azure.OpenAI.TextAnnotation]

        public init(value: String, annotations: [Microsoft.Azure.OpenAI.TextAnnotation]) {
            self.value = value
            self.annotations = annotations
        }
    }
}
