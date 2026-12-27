public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseItemList: Hashable, Sendable, JSON.Coded {
        public let object: Microsoft.Azure.OpenAI.ResponseItemList.Object
        public var data: [Microsoft.Azure.OpenAI.ItemResource]
        public var hasMore: Bool
        public var firstId: String
        public var lastId: String

        public init(data: [Microsoft.Azure.OpenAI.ItemResource], hasMore: Bool, firstId: String, lastId: String) {
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
            self.object = .list
        }

        private init(object: Microsoft.Azure.OpenAI.ResponseItemList.Object, data: [Microsoft.Azure.OpenAI.ItemResource], hasMore: Bool, firstId: String, lastId: String) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseItemList.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseItemList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
