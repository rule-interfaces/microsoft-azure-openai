public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentFilterResultsForResponsesAPI: Hashable, Sendable, JSON.Coded {
        public var jailbreak: Microsoft.Azure.OpenAI.ContentFilterDetectionResult
        public var taskAdherence: Microsoft.Azure.OpenAI.ContentFilterDetectionResult
        public var sexual: Microsoft.Azure.OpenAI.ContentFilterSeverityResult?
        public var hate: Microsoft.Azure.OpenAI.ContentFilterSeverityResult?
        public var violence: Microsoft.Azure.OpenAI.ContentFilterSeverityResult?
        public var selfHarm: Microsoft.Azure.OpenAI.ContentFilterSeverityResult?
        public var profanity: Microsoft.Azure.OpenAI.ContentFilterDetectionResult?
        public var customBlocklists: Microsoft.Azure.OpenAI.ContentFilterBlocklistResult?
        public var customTopics: Microsoft.Azure.OpenAI.ContentFilterCustomTopicResult?
        public var error: Microsoft.Azure.OpenAI.ContentFilterResultsForResponsesAPI.Error?
        public var protectedMaterialText: Microsoft.Azure.OpenAI.ContentFilterDetectionResult?
        public var protectedMaterialCode: Microsoft.Azure.OpenAI.ContentFilterResultsForResponsesAPI.ProtectedMaterialCode?
        public var ungroundedMaterial: Microsoft.Azure.OpenAI.ContentFilterCompletionTextSpanDetectionResult?
        public var personallyIdentifiableInformation: Microsoft.Azure.OpenAI.ContentFilterPersonallyIdentifiableInformationResult?
        public var indirectAttack: Microsoft.Azure.OpenAI.ContentFilterDetectionResult?

        public init(
            jailbreak: Microsoft.Azure.OpenAI.ContentFilterDetectionResult,
            taskAdherence: Microsoft.Azure.OpenAI.ContentFilterDetectionResult,
            sexual: Microsoft.Azure.OpenAI.ContentFilterSeverityResult? = nil,
            hate: Microsoft.Azure.OpenAI.ContentFilterSeverityResult? = nil,
            violence: Microsoft.Azure.OpenAI.ContentFilterSeverityResult? = nil,
            selfHarm: Microsoft.Azure.OpenAI.ContentFilterSeverityResult? = nil,
            profanity: Microsoft.Azure.OpenAI.ContentFilterDetectionResult? = nil,
            customBlocklists: Microsoft.Azure.OpenAI.ContentFilterBlocklistResult? = nil,
            customTopics: Microsoft.Azure.OpenAI.ContentFilterCustomTopicResult? = nil,
            error: Microsoft.Azure.OpenAI.ContentFilterResultsForResponsesAPI.Error? = nil,
            protectedMaterialText: Microsoft.Azure.OpenAI.ContentFilterDetectionResult? = nil,
            protectedMaterialCode: Microsoft.Azure.OpenAI.ContentFilterResultsForResponsesAPI.ProtectedMaterialCode? = nil,
            ungroundedMaterial: Microsoft.Azure.OpenAI.ContentFilterCompletionTextSpanDetectionResult? = nil,
            personallyIdentifiableInformation: Microsoft.Azure.OpenAI.ContentFilterPersonallyIdentifiableInformationResult? = nil,
            indirectAttack: Microsoft.Azure.OpenAI.ContentFilterDetectionResult? = nil
        ) {
            self.jailbreak = jailbreak
            self.taskAdherence = taskAdherence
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
            self.indirectAttack = indirectAttack
        }
    }
}

extension Microsoft.Azure.OpenAI.ContentFilterResultsForResponsesAPI.ProtectedMaterialCode {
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

extension Microsoft.Azure.OpenAI.ContentFilterResultsForResponsesAPI {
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

extension Microsoft.Azure.OpenAI.ContentFilterResultsForResponsesAPI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtectedMaterialCode: Hashable, Sendable, JSON.Coded {
        public var filtered: Bool
        public var detected: Bool
        public var citation: Microsoft.Azure.OpenAI.ContentFilterResultsForResponsesAPI.ProtectedMaterialCode.Citation?

        public init(filtered: Bool, detected: Bool, citation: Microsoft.Azure.OpenAI.ContentFilterResultsForResponsesAPI.ProtectedMaterialCode.Citation? = nil) {
            self.filtered = filtered
            self.detected = detected
            self.citation = citation
        }
    }
}
