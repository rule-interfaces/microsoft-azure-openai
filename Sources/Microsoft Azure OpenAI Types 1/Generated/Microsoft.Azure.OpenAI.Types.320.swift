public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsMessageCreationObjectMessageCreation: Hashable, Sendable, JSON.Coded {
        public var messageId: String

        public init(messageId: String) {
            self.messageId = messageId
        }
    }
}
