public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum ContainerSkill: Hashable, Sendable, JSON.Coded {
        indirect case skillReferenceParam(Microsoft.Azure.OpenAI.SkillReferenceParam)
        indirect case inlineSkillParam(Microsoft.Azure.OpenAI.InlineSkillParam)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.ContainerSkill {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("inline") { return .inlineSkillParam(try Microsoft.Azure.OpenAI.InlineSkillParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("skill_reference") { return .skillReferenceParam(try Microsoft.Azure.OpenAI.SkillReferenceParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .skillReferenceParam(let value): try Microsoft.Azure.OpenAI.SkillReferenceParam.coder.json(value)
                case .inlineSkillParam(let value): try Microsoft.Azure.OpenAI.InlineSkillParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
