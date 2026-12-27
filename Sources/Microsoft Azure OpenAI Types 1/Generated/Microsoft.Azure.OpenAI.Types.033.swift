public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListModelsResponse: Hashable, Sendable, JSON.Coded {
        public let object: Microsoft.Azure.OpenAI.ListModelsResponse.Object
        public var data: [Microsoft.Azure.OpenAI.Model]

        public init(data: [Microsoft.Azure.OpenAI.Model]) {
            self.data = data
            self.object = .list
        }

        private init(object: Microsoft.Azure.OpenAI.ListModelsResponse.Object, data: [Microsoft.Azure.OpenAI.Model]) {
            self.object = object
            self.data = data
        }
    }
}

extension Microsoft.Azure.OpenAI.ListModelsResponse.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ListModelsResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
