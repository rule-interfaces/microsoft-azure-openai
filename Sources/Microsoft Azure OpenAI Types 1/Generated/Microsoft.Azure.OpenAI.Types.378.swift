public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalEnvironmentResource: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.LocalEnvironmentResource.TypeValue

        public init() {
            self.type = .local
        }

        private init(type: Microsoft.Azure.OpenAI.LocalEnvironmentResource.TypeValue) {
            self.type = type
        }
    }
}

extension Microsoft.Azure.OpenAI.LocalEnvironmentResource.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.LocalEnvironmentResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case local
    }
}
