public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateThreadRequest: Hashable, Sendable, JSON.Coded {
        public var messages: [Microsoft.Azure.OpenAI.CreateMessageRequest]?
        public var toolResources: Microsoft.Azure.OpenAI.CreateThreadRequestToolResources?
        public var metadata: JSON?

        public init(messages: [Microsoft.Azure.OpenAI.CreateMessageRequest]? = nil, toolResources: Microsoft.Azure.OpenAI.CreateThreadRequestToolResources? = nil, metadata: JSON? = nil) {
            self.messages = messages
            self.toolResources = toolResources
            self.metadata = metadata
        }
    }
}
