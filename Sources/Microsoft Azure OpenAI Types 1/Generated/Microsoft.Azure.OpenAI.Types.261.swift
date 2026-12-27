public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlineSkillSourceParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.InlineSkillSourceParam.TypeValue
        public let mediaType: Microsoft.Azure.OpenAI.InlineSkillSourceParam.MediaType
        public var data: String

        public init(data: String) {
            self.data = data
            self.type = .base64
            self.mediaType = .applicationZip
        }

        private init(type: Microsoft.Azure.OpenAI.InlineSkillSourceParam.TypeValue, mediaType: Microsoft.Azure.OpenAI.InlineSkillSourceParam.MediaType, data: String) {
            self.type = type
            self.mediaType = mediaType
            self.data = data
        }
    }
}

extension Microsoft.Azure.OpenAI.InlineSkillSourceParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.InlineSkillSourceParam.MediaType {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.InlineSkillSourceParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case base64
    }
}

extension Microsoft.Azure.OpenAI.InlineSkillSourceParam {
    public enum MediaType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationZip = "application/zip"
    }
}
