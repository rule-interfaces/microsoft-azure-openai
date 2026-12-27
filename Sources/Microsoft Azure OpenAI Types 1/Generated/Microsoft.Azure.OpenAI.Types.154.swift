public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolChoiceAllowed: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ToolChoiceAllowed.TypeValue
        public var mode: Microsoft.Azure.OpenAI.ToolChoiceAllowed.Mode
        public var tools: [JSON]

        public init(mode: Microsoft.Azure.OpenAI.ToolChoiceAllowed.Mode, tools: [JSON]) {
            self.mode = mode
            self.tools = tools
            self.type = .allowedTools
        }

        private init(type: Microsoft.Azure.OpenAI.ToolChoiceAllowed.TypeValue, mode: Microsoft.Azure.OpenAI.ToolChoiceAllowed.Mode, tools: [JSON]) {
            self.type = type
            self.mode = mode
            self.tools = tools
        }
    }
}

extension Microsoft.Azure.OpenAI.ToolChoiceAllowed.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ToolChoiceAllowed.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .required: "required"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ToolChoiceAllowed {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allowedTools = "allowed_tools"
    }
}

extension Microsoft.Azure.OpenAI.ToolChoiceAllowed {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case required
        case other(String)
    }
}
