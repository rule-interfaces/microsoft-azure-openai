public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalRunOutputItem: Hashable, Sendable, JSON.Coded {
        public let object: Microsoft.Azure.OpenAI.EvalRunOutputItem.Object
        public var id: String
        public var runId: String
        public var evalId: String
        public var createdAt: Int64
        public var status: String
        public var datasourceItemId: Int64
        public var datasourceItem: JSON
        public var results: [Microsoft.Azure.OpenAI.EvalRunOutputItemResult]
        public var sample: Microsoft.Azure.OpenAI.EvalRunOutputItemSample

        public init(
            id: String,
            runId: String,
            evalId: String,
            createdAt: Int64,
            status: String,
            datasourceItemId: Int64,
            datasourceItem: JSON,
            results: [Microsoft.Azure.OpenAI.EvalRunOutputItemResult],
            sample: Microsoft.Azure.OpenAI.EvalRunOutputItemSample
        ) {
            self.id = id
            self.runId = runId
            self.evalId = evalId
            self.createdAt = createdAt
            self.status = status
            self.datasourceItemId = datasourceItemId
            self.datasourceItem = datasourceItem
            self.results = results
            self.sample = sample
            self.object = .evalRunOutputItem
        }

        private init(
            object: Microsoft.Azure.OpenAI.EvalRunOutputItem.Object,
            id: String,
            runId: String,
            evalId: String,
            createdAt: Int64,
            status: String,
            datasourceItemId: Int64,
            datasourceItem: JSON,
            results: [Microsoft.Azure.OpenAI.EvalRunOutputItemResult],
            sample: Microsoft.Azure.OpenAI.EvalRunOutputItemSample
        ) {
            self.object = object
            self.id = id
            self.runId = runId
            self.evalId = evalId
            self.createdAt = createdAt
            self.status = status
            self.datasourceItemId = datasourceItemId
            self.datasourceItem = datasourceItem
            self.results = results
            self.sample = sample
        }
    }
}

extension Microsoft.Azure.OpenAI.EvalRunOutputItem.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.EvalRunOutputItem {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case evalRunOutputItem = "eval.run.output_item"
    }
}
