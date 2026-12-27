public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEvalResponsesRunDataSourceInputMessagesItemReference: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSourceInputMessagesItemReference.TypeValue
        public var itemReference: String

        public init(itemReference: String) {
            self.itemReference = itemReference
            self.type = .itemReference
        }

        private init(type: Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSourceInputMessagesItemReference.TypeValue, itemReference: String) {
            self.type = type
            self.itemReference = itemReference
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSourceInputMessagesItemReference.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.CreateEvalResponsesRunDataSourceInputMessagesItemReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case itemReference = "item_reference"
    }
}
