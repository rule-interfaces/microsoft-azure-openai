public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsMessageCreationObject: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.RunStepDetailsMessageCreationObject.TypeValue
        public var messageCreation: Microsoft.Azure.OpenAI.RunStepDetailsMessageCreationObjectMessageCreation

        public init(messageCreation: Microsoft.Azure.OpenAI.RunStepDetailsMessageCreationObjectMessageCreation) {
            self.messageCreation = messageCreation
            self.type = .messageCreation
        }

        private init(type: Microsoft.Azure.OpenAI.RunStepDetailsMessageCreationObject.TypeValue, messageCreation: Microsoft.Azure.OpenAI.RunStepDetailsMessageCreationObjectMessageCreation) {
            self.type = type
            self.messageCreation = messageCreation
        }
    }
}

extension Microsoft.Azure.OpenAI.RunStepDetailsMessageCreationObject.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.RunStepDetailsMessageCreationObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case messageCreation = "message_creation"
    }
}
