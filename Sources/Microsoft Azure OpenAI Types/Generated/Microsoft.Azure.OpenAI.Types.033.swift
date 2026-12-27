public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPaginatedFineTuningJobsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Microsoft.Azure.OpenAI.FineTuningJob]
        public var hasMore: Bool
        public let object: Microsoft.Azure.OpenAI.ListPaginatedFineTuningJobsResponse.Object

        public init(data: [Microsoft.Azure.OpenAI.FineTuningJob], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
            self.object = .list
        }

        private init(data: [Microsoft.Azure.OpenAI.FineTuningJob], hasMore: Bool, object: Microsoft.Azure.OpenAI.ListPaginatedFineTuningJobsResponse.Object) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
        }
    }
}

extension Microsoft.Azure.OpenAI.ListPaginatedFineTuningJobsResponse.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ListPaginatedFineTuningJobsResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
