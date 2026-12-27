public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentFilterResultForPrompt: Hashable, Sendable, JSON.Coded {
        public var promptIndex: Int32?
        public var contentFilterResults: Microsoft.Azure.OpenAI.ContentFilterResultForPrompt.ContentFilterResults?

        public init(promptIndex: Int32? = nil, contentFilterResults: Microsoft.Azure.OpenAI.ContentFilterResultForPrompt.ContentFilterResults? = nil) {
            self.promptIndex = promptIndex
            self.contentFilterResults = contentFilterResults
        }
    }
}

extension Microsoft.Azure.OpenAI.ContentFilterResultForPrompt.ContentFilterResults {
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

extension Microsoft.Azure.OpenAI.ContentFilterResultForPrompt {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentFilterResults: Hashable, Sendable, JSON.Coded {
        public var jailbreak: Microsoft.Azure.OpenAI.ContentFilterDetectionResult
        public var indirectAttack: Microsoft.Azure.OpenAI.ContentFilterDetectionResult
        public var sexual: Microsoft.Azure.OpenAI.ContentFilterSeverityResult?
        public var hate: Microsoft.Azure.OpenAI.ContentFilterSeverityResult?
        public var violence: Microsoft.Azure.OpenAI.ContentFilterSeverityResult?
        public var selfHarm: Microsoft.Azure.OpenAI.ContentFilterSeverityResult?
        public var profanity: Microsoft.Azure.OpenAI.ContentFilterDetectionResult?
        public var customBlocklists: Microsoft.Azure.OpenAI.ContentFilterBlocklistResult?
        public var customTopics: Microsoft.Azure.OpenAI.ContentFilterCustomTopicResult?
        public var error: Microsoft.Azure.OpenAI.ContentFilterResultForPrompt.ContentFilterResults.Error?

        public init(
            jailbreak: Microsoft.Azure.OpenAI.ContentFilterDetectionResult,
            indirectAttack: Microsoft.Azure.OpenAI.ContentFilterDetectionResult,
            sexual: Microsoft.Azure.OpenAI.ContentFilterSeverityResult? = nil,
            hate: Microsoft.Azure.OpenAI.ContentFilterSeverityResult? = nil,
            violence: Microsoft.Azure.OpenAI.ContentFilterSeverityResult? = nil,
            selfHarm: Microsoft.Azure.OpenAI.ContentFilterSeverityResult? = nil,
            profanity: Microsoft.Azure.OpenAI.ContentFilterDetectionResult? = nil,
            customBlocklists: Microsoft.Azure.OpenAI.ContentFilterBlocklistResult? = nil,
            customTopics: Microsoft.Azure.OpenAI.ContentFilterCustomTopicResult? = nil,
            error: Microsoft.Azure.OpenAI.ContentFilterResultForPrompt.ContentFilterResults.Error? = nil
        ) {
            self.jailbreak = jailbreak
            self.indirectAttack = indirectAttack
            self.sexual = sexual
            self.hate = hate
            self.violence = violence
            self.selfHarm = selfHarm
            self.profanity = profanity
            self.customBlocklists = customBlocklists
            self.customTopics = customTopics
            self.error = error
        }
    }
}
