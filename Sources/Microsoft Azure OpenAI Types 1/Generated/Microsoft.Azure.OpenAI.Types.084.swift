public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerResourceExpiresAfter: Hashable, Sendable, JSON.Coded {
        public var anchor: String?
        public var minutes: Int64?

        public init(anchor: String? = nil, minutes: Int64? = nil) {
            self.anchor = anchor
            self.minutes = minutes
        }
    }
}

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemReferenceParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ItemReferenceParam.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .itemReference
        }

        private init(type: Microsoft.Azure.OpenAI.ItemReferenceParam.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension Microsoft.Azure.OpenAI.ItemReferenceParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ItemReferenceParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case itemReference = "item_reference"
    }
}
