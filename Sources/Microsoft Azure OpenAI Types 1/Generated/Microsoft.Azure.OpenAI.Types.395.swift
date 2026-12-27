public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomGrammarFormatParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.CustomGrammarFormatParam.TypeValue
        public var syntax: Microsoft.Azure.OpenAI.CustomGrammarFormatParam.Syntax
        public var definition: String

        public init(syntax: Microsoft.Azure.OpenAI.CustomGrammarFormatParam.Syntax, definition: String) {
            self.syntax = syntax
            self.definition = definition
            self.type = .grammar
        }

        private init(type: Microsoft.Azure.OpenAI.CustomGrammarFormatParam.TypeValue, syntax: Microsoft.Azure.OpenAI.CustomGrammarFormatParam.Syntax, definition: String) {
            self.type = type
            self.syntax = syntax
            self.definition = definition
        }
    }
}

extension Microsoft.Azure.OpenAI.CustomGrammarFormatParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.CustomGrammarFormatParam.Syntax {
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

extension Microsoft.Azure.OpenAI.CustomGrammarFormatParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case grammar
    }
}

extension Microsoft.Azure.OpenAI.CustomGrammarFormatParam {
    public enum Syntax: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lark
        case regex
        case other(String)
    }
}
