public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentInputImageContent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.MessageContentInputImageContent.TypeValue
        public var detail: Microsoft.Azure.OpenAI.MessageContentInputImageContent.Detail
        public var imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var fileId: String?

        public init(detail: Microsoft.Azure.OpenAI.MessageContentInputImageContent.Detail, imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, fileId: String? = nil) {
            self.detail = detail
            self.imageUrl = imageUrl
            self.fileId = fileId
            self.type = .inputImage
        }

        private init(
            type: Microsoft.Azure.OpenAI.MessageContentInputImageContent.TypeValue,
            detail: Microsoft.Azure.OpenAI.MessageContentInputImageContent.Detail,
            imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            fileId: String?
        ) {
            self.type = type
            self.detail = detail
            self.imageUrl = imageUrl
            self.fileId = fileId
        }
    }
}

extension Microsoft.Azure.OpenAI.MessageContentInputImageContent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.MessageContentInputImageContent.Detail {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "high": .high
            case "auto": .auto
            case "original": .original
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .high: "high"
        case .auto: "auto"
        case .original: "original"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.MessageContentInputImageContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputImage = "input_image"
    }
}

extension Microsoft.Azure.OpenAI.MessageContentInputImageContent {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case high
        case auto
        case original
        case other(String)
    }
}
