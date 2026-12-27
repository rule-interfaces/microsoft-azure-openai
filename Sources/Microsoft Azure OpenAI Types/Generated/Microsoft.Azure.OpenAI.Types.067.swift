public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModifyThreadRequestToolResources: Hashable, Sendable, JSON.Coded {
        public var codeInterpreter: Microsoft.Azure.OpenAI.ModifyThreadRequestToolResourcesCodeInterpreter?
        public var fileSearch: Microsoft.Azure.OpenAI.ModifyThreadRequestToolResourcesFileSearch?

        public init(
            codeInterpreter: Microsoft.Azure.OpenAI.ModifyThreadRequestToolResourcesCodeInterpreter? = nil,
            fileSearch: Microsoft.Azure.OpenAI.ModifyThreadRequestToolResourcesFileSearch? = nil
        ) {
            self.codeInterpreter = codeInterpreter
            self.fileSearch = fileSearch
        }
    }
}
