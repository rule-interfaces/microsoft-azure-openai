public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateThreadRequestToolResourcesCodeInterpreter: Hashable, Sendable, JSON.Coded {
        public var fileIds: [String]?

        public init(fileIds: [String]? = nil) {
            self.fileIds = fileIds
        }
    }
}

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModifyThreadRequestToolResourcesCodeInterpreter: Hashable, Sendable, JSON.Coded {
        public var fileIds: [String]?

        public init(fileIds: [String]? = nil) {
            self.fileIds = fileIds
        }
    }
}
