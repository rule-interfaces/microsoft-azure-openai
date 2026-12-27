public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentFilterResultForChoice: Hashable, Sendable, JSON.Coded {
        public var sexual: Microsoft.Azure.OpenAI.ContentFilterSeverityResult?
        public var hate: Microsoft.Azure.OpenAI.ContentFilterSeverityResult?
        public var violence: Microsoft.Azure.OpenAI.ContentFilterSeverityResult?
        public var selfHarm: Microsoft.Azure.OpenAI.ContentFilterSeverityResult?
        public var profanity: Microsoft.Azure.OpenAI.ContentFilterDetectionResult?
        public var customBlocklists: Microsoft.Azure.OpenAI.ContentFilterBlocklistResult?
        public var customTopics: Microsoft.Azure.OpenAI.ContentFilterCustomTopicResult?
        public var error: Microsoft.Azure.OpenAI.ContentFilterResultForChoice.Error?
        public var protectedMaterialText: Microsoft.Azure.OpenAI.ContentFilterDetectionResult?
        public var protectedMaterialCode: Microsoft.Azure.OpenAI.ContentFilterResultForChoice.ProtectedMaterialCode?
        public var ungroundedMaterial: Microsoft.Azure.OpenAI.ContentFilterCompletionTextSpanDetectionResult?
        public var personallyIdentifiableInformation: Microsoft.Azure.OpenAI.ContentFilterPersonallyIdentifiableInformationResult?

        public init(
            sexual: Microsoft.Azure.OpenAI.ContentFilterSeverityResult? = nil,
            hate: Microsoft.Azure.OpenAI.ContentFilterSeverityResult? = nil,
            violence: Microsoft.Azure.OpenAI.ContentFilterSeverityResult? = nil,
            selfHarm: Microsoft.Azure.OpenAI.ContentFilterSeverityResult? = nil,
            profanity: Microsoft.Azure.OpenAI.ContentFilterDetectionResult? = nil,
            customBlocklists: Microsoft.Azure.OpenAI.ContentFilterBlocklistResult? = nil,
            customTopics: Microsoft.Azure.OpenAI.ContentFilterCustomTopicResult? = nil,
            error: Microsoft.Azure.OpenAI.ContentFilterResultForChoice.Error? = nil,
            protectedMaterialText: Microsoft.Azure.OpenAI.ContentFilterDetectionResult? = nil,
            protectedMaterialCode: Microsoft.Azure.OpenAI.ContentFilterResultForChoice.ProtectedMaterialCode? = nil,
            ungroundedMaterial: Microsoft.Azure.OpenAI.ContentFilterCompletionTextSpanDetectionResult? = nil,
            personallyIdentifiableInformation: Microsoft.Azure.OpenAI.ContentFilterPersonallyIdentifiableInformationResult? = nil
        ) {
            self.sexual = sexual
            self.hate = hate
            self.violence = violence
            self.selfHarm = selfHarm
            self.profanity = profanity
            self.customBlocklists = customBlocklists
            self.customTopics = customTopics
            self.error = error
            self.protectedMaterialText = protectedMaterialText
            self.protectedMaterialCode = protectedMaterialCode
            self.ungroundedMaterial = ungroundedMaterial
            self.personallyIdentifiableInformation = personallyIdentifiableInformation
        }
    }
}

extension Microsoft.Azure.OpenAI.ContentFilterResultForChoice.ProtectedMaterialCode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Citation: Hashable, Sendable, JSON.Coded {
        public var license: String?
        @Named("URL")
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(license: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.license = license
            self.url = url
        }
    }
}

extension Microsoft.Azure.OpenAI.ContentFilterResultForChoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: Int32
        public var message: String

        public init(code: Int32, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Microsoft.Azure.OpenAI.ContentFilterResultForChoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtectedMaterialCode: Hashable, Sendable, JSON.Coded {
        public var filtered: Bool
        public var detected: Bool
        public var citation: Microsoft.Azure.OpenAI.ContentFilterResultForChoice.ProtectedMaterialCode.Citation?

        public init(filtered: Bool, detected: Bool, citation: Microsoft.Azure.OpenAI.ContentFilterResultForChoice.ProtectedMaterialCode.Citation? = nil) {
            self.filtered = filtered
            self.detected = detected
            self.citation = citation
        }
    }
}
