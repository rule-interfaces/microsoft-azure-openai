public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentImageUrlObject: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.MessageContentImageUrlObject.TypeValue
        public var imageUrl: Microsoft.Azure.OpenAI.MessageContentImageUrlObjectImageUrl

        public init(imageUrl: Microsoft.Azure.OpenAI.MessageContentImageUrlObjectImageUrl) {
            self.imageUrl = imageUrl
            self.type = .imageUrl
        }

        private init(type: Microsoft.Azure.OpenAI.MessageContentImageUrlObject.TypeValue, imageUrl: Microsoft.Azure.OpenAI.MessageContentImageUrlObjectImageUrl) {
            self.type = type
            self.imageUrl = imageUrl
        }
    }
}

extension Microsoft.Azure.OpenAI.MessageContentImageUrlObject.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.MessageContentImageUrlObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageUrl = "image_url"
    }
}
