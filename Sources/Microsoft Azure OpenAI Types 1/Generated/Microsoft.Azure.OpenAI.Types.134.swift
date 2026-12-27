public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuningJobCheckpoint: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAt: Int64
        public var fineTunedModelCheckpoint: String
        public var stepNumber: Int64
        public var metrics: Microsoft.Azure.OpenAI.FineTuningJobCheckpointMetrics
        public var fineTuningJobId: String
        public let object: Microsoft.Azure.OpenAI.FineTuningJobCheckpoint.Object

        public init(id: String, createdAt: Int64, fineTunedModelCheckpoint: String, stepNumber: Int64, metrics: Microsoft.Azure.OpenAI.FineTuningJobCheckpointMetrics, fineTuningJobId: String) {
            self.id = id
            self.createdAt = createdAt
            self.fineTunedModelCheckpoint = fineTunedModelCheckpoint
            self.stepNumber = stepNumber
            self.metrics = metrics
            self.fineTuningJobId = fineTuningJobId
            self.object = .fineTuningJobCheckpoint
        }

        private init(
            id: String,
            createdAt: Int64,
            fineTunedModelCheckpoint: String,
            stepNumber: Int64,
            metrics: Microsoft.Azure.OpenAI.FineTuningJobCheckpointMetrics,
            fineTuningJobId: String,
            object: Microsoft.Azure.OpenAI.FineTuningJobCheckpoint.Object
        ) {
            self.id = id
            self.createdAt = createdAt
            self.fineTunedModelCheckpoint = fineTunedModelCheckpoint
            self.stepNumber = stepNumber
            self.metrics = metrics
            self.fineTuningJobId = fineTuningJobId
            self.object = object
        }
    }
}

extension Microsoft.Azure.OpenAI.FineTuningJobCheckpoint.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.FineTuningJobCheckpoint {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fineTuningJobCheckpoint = "fine_tuning.job.checkpoint"
    }
}
