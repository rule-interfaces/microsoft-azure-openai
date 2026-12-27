public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkillReferenceParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.SkillReferenceParam.TypeValue
        public var skillId: String
        public var version: String?

        public init(skillId: String, version: String? = nil) {
            self.skillId = skillId
            self.version = version
            self.type = .skillReference
        }

        private init(type: Microsoft.Azure.OpenAI.SkillReferenceParam.TypeValue, skillId: String, version: String?) {
            self.type = type
            self.skillId = skillId
            self.version = version
        }
    }
}

extension Microsoft.Azure.OpenAI.SkillReferenceParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.SkillReferenceParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skillReference = "skill_reference"
    }
}
