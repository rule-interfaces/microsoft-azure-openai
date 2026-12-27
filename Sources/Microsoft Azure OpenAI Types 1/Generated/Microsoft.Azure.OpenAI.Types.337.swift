public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomToolChatCompletionsCustomFormatGrammarGrammar: Hashable, Sendable, JSON.Coded {
        public var definition: String
        public var syntax: Microsoft.Azure.OpenAI.CustomToolChatCompletionsCustomFormatGrammarGrammar.Syntax

        public init(definition: String, syntax: Microsoft.Azure.OpenAI.CustomToolChatCompletionsCustomFormatGrammarGrammar.Syntax) {
            self.definition = definition
            self.syntax = syntax
        }
    }
}

extension Microsoft.Azure.OpenAI.CustomToolChatCompletionsCustomFormatGrammarGrammar.Syntax {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "lark": .lark
            case "regex": .regex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lark: "lark"
        case .regex: "regex"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.CustomToolChatCompletionsCustomFormatGrammarGrammar {
    public enum Syntax: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lark
        case regex
        case other(String)
    }
}
