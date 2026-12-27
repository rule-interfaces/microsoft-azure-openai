public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadObjectToolResources: Hashable, Sendable, JSON.Coded {
        public var codeInterpreter: Microsoft.Azure.OpenAI.ThreadObjectToolResourcesCodeInterpreter?
        public var fileSearch: Microsoft.Azure.OpenAI.ThreadObjectToolResourcesFileSearch?

        public init(codeInterpreter: Microsoft.Azure.OpenAI.ThreadObjectToolResourcesCodeInterpreter? = nil, fileSearch: Microsoft.Azure.OpenAI.ThreadObjectToolResourcesFileSearch? = nil) {
            self.codeInterpreter = codeInterpreter
            self.fileSearch = fileSearch
        }
    }
}
