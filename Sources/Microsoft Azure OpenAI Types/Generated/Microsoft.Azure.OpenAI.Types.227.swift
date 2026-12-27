public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum EvalItemContentItemObject: Hashable, Sendable, JSON.Coded {
        indirect case evalItemContentOutputText(Microsoft.Azure.OpenAI.EvalItemContentOutputText)
        indirect case evalItemInputImage(Microsoft.Azure.OpenAI.EvalItemInputImage)
        indirect case inputAudio(Microsoft.Azure.OpenAI.InputAudio)
        indirect case evalItemContentItemObjectInputTextContent(Microsoft.Azure.OpenAI.EvalItemContentItemObjectInputTextContent)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.EvalItemContentItemObject {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("output_text") { return .evalItemContentOutputText(try Microsoft.Azure.OpenAI.EvalItemContentOutputText.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .evalItemInputImage(try Microsoft.Azure.OpenAI.EvalItemInputImage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_audio") { return .inputAudio(try Microsoft.Azure.OpenAI.InputAudio.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_text") {
                    return .evalItemContentItemObjectInputTextContent(try Microsoft.Azure.OpenAI.EvalItemContentItemObjectInputTextContent.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .evalItemContentOutputText(let value): try Microsoft.Azure.OpenAI.EvalItemContentOutputText.coder.json(value)
                case .evalItemInputImage(let value): try Microsoft.Azure.OpenAI.EvalItemInputImage.coder.json(value)
                case .inputAudio(let value): try Microsoft.Azure.OpenAI.InputAudio.coder.json(value)
                case .evalItemContentItemObjectInputTextContent(let value): try Microsoft.Azure.OpenAI.EvalItemContentItemObjectInputTextContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
