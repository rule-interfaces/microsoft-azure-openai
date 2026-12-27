public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomToolChatCompletionsCustomFormatGrammar: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.CustomToolChatCompletionsCustomFormatGrammar.TypeValue
        public var grammar: Microsoft.Azure.OpenAI.CustomToolChatCompletionsCustomFormatGrammarGrammar

        public init(grammar: Microsoft.Azure.OpenAI.CustomToolChatCompletionsCustomFormatGrammarGrammar) {
            self.grammar = grammar
            self.type = .grammar
        }

        private init(type: Microsoft.Azure.OpenAI.CustomToolChatCompletionsCustomFormatGrammar.TypeValue, grammar: Microsoft.Azure.OpenAI.CustomToolChatCompletionsCustomFormatGrammarGrammar) {
            self.type = type
            self.grammar = grammar
        }
    }
}

extension Microsoft.Azure.OpenAI.CustomToolChatCompletionsCustomFormatGrammar.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.CustomToolChatCompletionsCustomFormatGrammar {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case grammar
    }
}
