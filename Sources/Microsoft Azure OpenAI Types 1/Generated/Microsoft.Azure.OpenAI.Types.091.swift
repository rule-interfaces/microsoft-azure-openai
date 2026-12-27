public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputItemCompactionSummaryItemParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.InputItemCompactionSummaryItemParam.TypeValue
        public var encryptedContent: String
        public var id: String?

        public init(encryptedContent: String, id: String? = nil) {
            self.encryptedContent = encryptedContent
            self.id = id
            self.type = .compaction
        }

        private init(type: Microsoft.Azure.OpenAI.InputItemCompactionSummaryItemParam.TypeValue, encryptedContent: String, id: String?) {
            self.type = type
            self.encryptedContent = encryptedContent
            self.id = id
        }
    }
}

extension Microsoft.Azure.OpenAI.InputItemCompactionSummaryItemParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.InputItemCompactionSummaryItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case compaction
    }
}
