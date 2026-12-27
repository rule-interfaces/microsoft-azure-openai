public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationReference: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateThreadAndRunRequestToolResources: Hashable, Sendable, JSON.Coded {
        public var codeInterpreter: Microsoft.Azure.OpenAI.CreateThreadAndRunRequestToolResourcesCodeInterpreter?
        public var fileSearch: Microsoft.Azure.OpenAI.CreateThreadAndRunRequestToolResourcesFileSearch?

        public init(
            codeInterpreter: Microsoft.Azure.OpenAI.CreateThreadAndRunRequestToolResourcesCodeInterpreter? = nil,
            fileSearch: Microsoft.Azure.OpenAI.CreateThreadAndRunRequestToolResourcesFileSearch? = nil
        ) {
            self.codeInterpreter = codeInterpreter
            self.fileSearch = fileSearch
        }
    }
}
