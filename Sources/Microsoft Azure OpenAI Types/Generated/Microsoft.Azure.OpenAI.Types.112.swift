public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum CreateEvalItem: Hashable, Sendable, JSON.Coded {
        indirect case object(Microsoft.Azure.OpenAI.CreateEvalItem.Object)
        indirect case evalItem(Microsoft.Azure.OpenAI.EvalItem)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.CreateEvalItem {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Microsoft.Azure.OpenAI.has(json, ["role", "content"]) {
                    do throws(JSON.Error) {
                        return .object(try Microsoft.Azure.OpenAI.CreateEvalItem.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Microsoft.Azure.OpenAI.has(json, ["role", "content"]) { return .evalItem(try Microsoft.Azure.OpenAI.EvalItem.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Microsoft.Azure.OpenAI.CreateEvalItem.Object.coder.json(value)
                case .evalItem(let value): try Microsoft.Azure.OpenAI.EvalItem.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.CreateEvalItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: String

        public init(role: String, content: String) {
            self.role = role
            self.content = content
        }
    }
}
