public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Microsoft_Azure_OpenAI_Types

extension MicrosoftAzureOpenAIContracts.API.Threads.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Steps: Steps.Interface, Sendable {
        public protocol Interface {
            func list(
                threadId: String,
                runId: String,
                _ query: MicrosoftAzureOpenAIContracts.API.Threads.Runs.Steps.Request.ListQuery
            ) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.ListRunStepsResponse
            func get(threadId: String, runId: String, stepId: String) async throws(Microsoft.Azure.OpenAI.Failure) -> Microsoft.Azure.OpenAI.RunStepObject
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Runs.Steps: HTTP.Interface {}

extension MicrosoftAzureOpenAIContracts.API.Threads.Runs.Steps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "threads"
        \.threadId
        "runs"
        \.runId
        "steps"
        HTTP.Query.form(MicrosoftAzureOpenAIContracts.API.Threads.Runs.Steps.Request.ListQuery.self)
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Runs.Steps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "threads"
        \.threadId
        "runs"
        \.runId
        "steps"
        \.stepId
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Runs.Steps {
    public enum Request {}
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Runs.Steps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: MicrosoftAzureOpenAIContracts.API.Threads.Runs.Steps.Request.ListQuery.Order?
        public var after: String?
        public var before: String?

        public init(limit: Int64? = nil, order: MicrosoftAzureOpenAIContracts.API.Threads.Runs.Steps.Request.ListQuery.Order? = nil, after: String? = nil, before: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
            self.before = before
        }
    }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Runs.Steps.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension MicrosoftAzureOpenAIContracts.API.Threads.Runs.Steps.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
