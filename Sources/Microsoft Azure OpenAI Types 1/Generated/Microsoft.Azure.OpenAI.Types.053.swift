public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitToolOutputsRunRequestToolOutputs: Hashable, Sendable, JSON.Coded {
        public var toolCallId: String?
        public var output: String?

        public init(toolCallId: String? = nil, output: String? = nil) {
            self.toolCallId = toolCallId
            self.output = output
        }
    }
}

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentImageFileObject: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.MessageContentImageFileObject.TypeValue
        public var imageFile: Microsoft.Azure.OpenAI.MessageContentImageFileObjectImageFile

        public init(imageFile: Microsoft.Azure.OpenAI.MessageContentImageFileObjectImageFile) {
            self.imageFile = imageFile
            self.type = .imageFile
        }

        private init(type: Microsoft.Azure.OpenAI.MessageContentImageFileObject.TypeValue, imageFile: Microsoft.Azure.OpenAI.MessageContentImageFileObjectImageFile) {
            self.type = type
            self.imageFile = imageFile
        }
    }
}

extension Microsoft.Azure.OpenAI.MessageContentImageFileObject.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.MessageContentImageFileObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageFile = "image_file"
    }
}
