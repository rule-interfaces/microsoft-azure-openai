public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateThreadRequestToolResources: Hashable, Sendable, JSON.Coded {
        public var codeInterpreter: Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesCodeInterpreter?
        public var fileSearch: Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesFileSearch?

        public init(
            codeInterpreter: Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesCodeInterpreter? = nil,
            fileSearch: Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesFileSearch? = nil
        ) {
            self.codeInterpreter = codeInterpreter
            self.fileSearch = fileSearch
        }
    }
}
