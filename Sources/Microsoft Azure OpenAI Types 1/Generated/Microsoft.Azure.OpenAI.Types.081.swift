public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlineSkillParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.InlineSkillParam.TypeValue
        public var name: String
        public var description: String
        public var source: Microsoft.Azure.OpenAI.InlineSkillSourceParam

        public init(name: String, description: String, source: Microsoft.Azure.OpenAI.InlineSkillSourceParam) {
            self.name = name
            self.description = description
            self.source = source
            self.type = .inline
        }

        private init(type: Microsoft.Azure.OpenAI.InlineSkillParam.TypeValue, name: String, description: String, source: Microsoft.Azure.OpenAI.InlineSkillSourceParam) {
            self.type = type
            self.name = name
            self.description = description
            self.source = source
        }
    }
}

extension Microsoft.Azure.OpenAI.InlineSkillParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.InlineSkillParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inline
    }
}
