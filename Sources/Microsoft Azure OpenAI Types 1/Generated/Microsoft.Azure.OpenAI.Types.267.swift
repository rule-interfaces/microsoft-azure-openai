public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchActionFind: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.WebSearchActionFind.TypeValue
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var pattern: String

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, pattern: String) {
            self.url = url
            self.pattern = pattern
            self.type = .findInPage
        }

        private init(type: Microsoft.Azure.OpenAI.WebSearchActionFind.TypeValue, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, pattern: String) {
            self.type = type
            self.url = url
            self.pattern = pattern
        }
    }
}

extension Microsoft.Azure.OpenAI.WebSearchActionFind.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.WebSearchActionFind {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case findInPage = "find_in_page"
    }
}
