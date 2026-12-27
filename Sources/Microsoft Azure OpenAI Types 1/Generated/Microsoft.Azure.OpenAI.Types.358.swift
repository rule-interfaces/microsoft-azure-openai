public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchActionSearchSources: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.WebSearchActionSearchSources.TypeValue
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.url = url
            self.type = .url
        }

        private init(type: Microsoft.Azure.OpenAI.WebSearchActionSearchSources.TypeValue, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.type = type
            self.url = url
        }
    }
}

extension Microsoft.Azure.OpenAI.WebSearchActionSearchSources.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.WebSearchActionSearchSources {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case url
    }
}
