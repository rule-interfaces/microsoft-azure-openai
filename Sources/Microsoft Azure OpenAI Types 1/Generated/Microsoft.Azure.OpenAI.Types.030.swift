public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFineTuningJobEventsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Microsoft.Azure.OpenAI.FineTuningJobEvent]
        public let object: Microsoft.Azure.OpenAI.ListFineTuningJobEventsResponse.Object
        public var hasMore: Bool

        public init(data: [Microsoft.Azure.OpenAI.FineTuningJobEvent], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
            self.object = .list
        }

        private init(data: [Microsoft.Azure.OpenAI.FineTuningJobEvent], object: Microsoft.Azure.OpenAI.ListFineTuningJobEventsResponse.Object, hasMore: Bool) {
            self.data = data
            self.object = object
            self.hasMore = hasMore
        }
    }
}

extension Microsoft.Azure.OpenAI.ListFineTuningJobEventsResponse.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ListFineTuningJobEventsResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
