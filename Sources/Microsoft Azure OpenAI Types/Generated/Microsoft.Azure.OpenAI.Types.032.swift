public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFineTuningJobCheckpointsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Microsoft.Azure.OpenAI.FineTuningJobCheckpoint]
        public let object: Microsoft.Azure.OpenAI.ListFineTuningJobCheckpointsResponse.Object
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(data: [Microsoft.Azure.OpenAI.FineTuningJobCheckpoint], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
            self.object = .list
        }

        private init(
            data: [Microsoft.Azure.OpenAI.FineTuningJobCheckpoint],
            object: Microsoft.Azure.OpenAI.ListFineTuningJobCheckpointsResponse.Object,
            hasMore: Bool,
            firstId: String?,
            lastId: String?
        ) {
            self.data = data
            self.object = object
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension Microsoft.Azure.OpenAI.ListFineTuningJobCheckpointsResponse.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ListFineTuningJobCheckpointsResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
