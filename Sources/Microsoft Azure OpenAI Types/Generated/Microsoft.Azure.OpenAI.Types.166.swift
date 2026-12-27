public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum MessageObjectContent: Hashable, Sendable, JSON.Coded {
        indirect case messageContentImageUrlObject(Microsoft.Azure.OpenAI.MessageContentImageUrlObject)
        indirect case messageContentTextObject(Microsoft.Azure.OpenAI.MessageContentTextObject)
        indirect case messageContentRefusalObject(Microsoft.Azure.OpenAI.MessageContentRefusalObject)
        indirect case messageContentImageFileObject(Microsoft.Azure.OpenAI.MessageContentImageFileObject)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.MessageObjectContent {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("image_url") { return .messageContentImageUrlObject(try Microsoft.Azure.OpenAI.MessageContentImageUrlObject.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .messageContentTextObject(try Microsoft.Azure.OpenAI.MessageContentTextObject.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("refusal") { return .messageContentRefusalObject(try Microsoft.Azure.OpenAI.MessageContentRefusalObject.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_file") { return .messageContentImageFileObject(try Microsoft.Azure.OpenAI.MessageContentImageFileObject.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .messageContentImageUrlObject(let value): try Microsoft.Azure.OpenAI.MessageContentImageUrlObject.coder.json(value)
                case .messageContentTextObject(let value): try Microsoft.Azure.OpenAI.MessageContentTextObject.coder.json(value)
                case .messageContentRefusalObject(let value): try Microsoft.Azure.OpenAI.MessageContentRefusalObject.coder.json(value)
                case .messageContentImageFileObject(let value): try Microsoft.Azure.OpenAI.MessageContentImageFileObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
