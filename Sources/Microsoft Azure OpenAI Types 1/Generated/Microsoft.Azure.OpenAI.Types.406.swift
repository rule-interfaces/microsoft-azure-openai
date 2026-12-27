public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestMessageContentPartImageImageUrl: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var detail: Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartImageImageUrl.Detail?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, detail: Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartImageImageUrl.Detail? = nil) {
            self.url = url
            self.detail = detail
        }
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartImageImageUrl.Detail {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "low": .low
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .low: "low"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartImageImageUrl {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case low
        case high
        case other(String)
    }
}
