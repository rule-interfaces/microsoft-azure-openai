public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentOutputTextContent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.MessageContentOutputTextContent.TypeValue
        public var text: String
        public var annotations: [Microsoft.Azure.OpenAI.Annotation]
        public var logprobs: [Microsoft.Azure.OpenAI.LogProb]

        public init(text: String, annotations: [Microsoft.Azure.OpenAI.Annotation], logprobs: [Microsoft.Azure.OpenAI.LogProb]) {
            self.text = text
            self.annotations = annotations
            self.logprobs = logprobs
            self.type = .outputText
        }

        private init(
            type: Microsoft.Azure.OpenAI.MessageContentOutputTextContent.TypeValue,
            text: String,
            annotations: [Microsoft.Azure.OpenAI.Annotation],
            logprobs: [Microsoft.Azure.OpenAI.LogProb]
        ) {
            self.type = type
            self.text = text
            self.annotations = annotations
            self.logprobs = logprobs
        }
    }
}

extension Microsoft.Azure.OpenAI.MessageContentOutputTextContent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.MessageContentOutputTextContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outputText = "output_text"
    }
}
