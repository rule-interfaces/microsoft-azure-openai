public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentTextObject: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.MessageContentTextObject.TypeValue
        public var text: Microsoft.Azure.OpenAI.MessageContentTextObjectText

        public init(text: Microsoft.Azure.OpenAI.MessageContentTextObjectText) {
            self.text = text
            self.type = .text
        }

        private init(type: Microsoft.Azure.OpenAI.MessageContentTextObject.TypeValue, text: Microsoft.Azure.OpenAI.MessageContentTextObjectText) {
            self.type = type
            self.text = text
        }
    }
}

extension Microsoft.Azure.OpenAI.MessageContentTextObject.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.MessageContentTextObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
