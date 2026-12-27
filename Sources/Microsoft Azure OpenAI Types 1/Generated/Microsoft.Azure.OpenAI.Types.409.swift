public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionResponseMessageAnnotationsUrlCitation: Hashable, Sendable, JSON.Coded {
        public var endIndex: Int64
        public var startIndex: Int64
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var title: String

        public init(endIndex: Int64, startIndex: Int64, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, title: String) {
            self.endIndex = endIndex
            self.startIndex = startIndex
            self.url = url
            self.title = title
        }
    }
}
