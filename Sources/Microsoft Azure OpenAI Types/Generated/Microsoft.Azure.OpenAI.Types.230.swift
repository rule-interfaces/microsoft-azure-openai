public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum TextAnnotation: Hashable, Sendable, JSON.Coded {
        indirect case messageContentTextAnnotationsFileCitationObject(Microsoft.Azure.OpenAI.MessageContentTextAnnotationsFileCitationObject)
        indirect case messageContentTextAnnotationsFilePathObject(Microsoft.Azure.OpenAI.MessageContentTextAnnotationsFilePathObject)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.TextAnnotation {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("file_citation") {
                    return .messageContentTextAnnotationsFileCitationObject(try Microsoft.Azure.OpenAI.MessageContentTextAnnotationsFileCitationObject.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("file_path") {
                    return .messageContentTextAnnotationsFilePathObject(try Microsoft.Azure.OpenAI.MessageContentTextAnnotationsFilePathObject.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .messageContentTextAnnotationsFileCitationObject(let value): try Microsoft.Azure.OpenAI.MessageContentTextAnnotationsFileCitationObject.coder.json(value)
                case .messageContentTextAnnotationsFilePathObject(let value): try Microsoft.Azure.OpenAI.MessageContentTextAnnotationsFilePathObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
