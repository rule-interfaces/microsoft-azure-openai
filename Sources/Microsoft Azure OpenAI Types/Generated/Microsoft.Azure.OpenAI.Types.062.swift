public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMessageRequest: Hashable, Sendable, JSON.Coded {
        public var role: Microsoft.Azure.OpenAI.CreateMessageRequest.Role
        public var content: Microsoft.Azure.OpenAI.CreateMessageRequest.Content
        public var attachments: [Microsoft.Azure.OpenAI.CreateMessageRequestAttachments]?
        public var metadata: JSON?

        public init(
            role: Microsoft.Azure.OpenAI.CreateMessageRequest.Role,
            content: Microsoft.Azure.OpenAI.CreateMessageRequest.Content,
            attachments: [Microsoft.Azure.OpenAI.CreateMessageRequestAttachments]? = nil,
            metadata: JSON? = nil
        ) {
            self.role = role
            self.content = content
            self.attachments = attachments
            self.metadata = metadata
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateMessageRequest.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "assistant": .assistant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .assistant: "assistant"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateMessageRequest.Content.List {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("image_file") { return .messageContentImageFileObject(try Microsoft.Azure.OpenAI.MessageContentImageFileObject.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_url") { return .messageContentImageUrlObject(try Microsoft.Azure.OpenAI.MessageContentImageUrlObject.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .messageRequestContentTextObject(try Microsoft.Azure.OpenAI.MessageRequestContentTextObject.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .messageContentImageFileObject(let value): try Microsoft.Azure.OpenAI.MessageContentImageFileObject.coder.json(value)
                case .messageContentImageUrlObject(let value): try Microsoft.Azure.OpenAI.MessageContentImageUrlObject.coder.json(value)
                case .messageRequestContentTextObject(let value): try Microsoft.Azure.OpenAI.MessageRequestContentTextObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.CreateMessageRequest.Content {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Microsoft.Azure.OpenAI.CreateMessageRequest.Content.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Microsoft.Azure.OpenAI.CreateMessageRequest.Content.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.CreateMessageRequest.Content {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case messageContentImageFileObject(Microsoft.Azure.OpenAI.MessageContentImageFileObject)
        indirect case messageContentImageUrlObject(Microsoft.Azure.OpenAI.MessageContentImageUrlObject)
        indirect case messageRequestContentTextObject(Microsoft.Azure.OpenAI.MessageRequestContentTextObject)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.CreateMessageRequest {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case assistant
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.CreateMessageRequest {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Microsoft.Azure.OpenAI.CreateMessageRequest.Content.List])
        case other(JSON)
    }
}
