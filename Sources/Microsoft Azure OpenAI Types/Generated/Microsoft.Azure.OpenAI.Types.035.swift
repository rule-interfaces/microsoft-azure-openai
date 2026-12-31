public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuningJob: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAt: Int64
        public var hyperparameters: Microsoft.Azure.OpenAI.FineTuningJobHyperparameters
        public var model: String
        public let object: Microsoft.Azure.OpenAI.FineTuningJob.Object
        public var organizationId: String
        public var resultFiles: [String]
        public var status: Microsoft.Azure.OpenAI.FineTuningJob.Status
        public var trainingFile: String
        public var seed: Int64
        public var error: Microsoft.Azure.OpenAI.FineTuningJobError?
        public var fineTunedModel: String?
        public var finishedAt: Int64?
        public var trainedTokens: Int64?
        public var validationFile: String?
        public var integrations: [Microsoft.Azure.OpenAI.FineTuningIntegration]?
        public var estimatedFinish: Int64?
        public var method: Microsoft.Azure.OpenAI.FineTuneMethod?
        public var metadata: JSON?

        @inline(never)
        public init(
            id: String,
            createdAt: Int64,
            hyperparameters: Microsoft.Azure.OpenAI.FineTuningJobHyperparameters,
            model: String,
            organizationId: String,
            resultFiles: [String],
            status: Microsoft.Azure.OpenAI.FineTuningJob.Status,
            trainingFile: String,
            seed: Int64,
            error: Microsoft.Azure.OpenAI.FineTuningJobError? = nil,
            fineTunedModel: String? = nil,
            finishedAt: Int64? = nil,
            trainedTokens: Int64? = nil,
            validationFile: String? = nil,
            integrations: [Microsoft.Azure.OpenAI.FineTuningIntegration]? = nil,
            estimatedFinish: Int64? = nil,
            method: Microsoft.Azure.OpenAI.FineTuneMethod? = nil,
            metadata: JSON? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.hyperparameters = hyperparameters
            self.model = model
            self.organizationId = organizationId
            self.resultFiles = resultFiles
            self.status = status
            self.trainingFile = trainingFile
            self.seed = seed
            self.error = error
            self.fineTunedModel = fineTunedModel
            self.finishedAt = finishedAt
            self.trainedTokens = trainedTokens
            self.validationFile = validationFile
            self.integrations = integrations
            self.estimatedFinish = estimatedFinish
            self.method = method
            self.metadata = metadata
            self.object = .fineTuningJob
        }

        private init(
            id: String,
            createdAt: Int64,
            hyperparameters: Microsoft.Azure.OpenAI.FineTuningJobHyperparameters,
            model: String,
            object: Microsoft.Azure.OpenAI.FineTuningJob.Object,
            organizationId: String,
            resultFiles: [String],
            status: Microsoft.Azure.OpenAI.FineTuningJob.Status,
            trainingFile: String,
            seed: Int64,
            error: Microsoft.Azure.OpenAI.FineTuningJobError?,
            fineTunedModel: String?,
            finishedAt: Int64?,
            trainedTokens: Int64?,
            validationFile: String?,
            integrations: [Microsoft.Azure.OpenAI.FineTuningIntegration]?,
            estimatedFinish: Int64?,
            method: Microsoft.Azure.OpenAI.FineTuneMethod?,
            metadata: JSON?
        ) {
            self.id = id
            self.createdAt = createdAt
            self.hyperparameters = hyperparameters
            self.model = model
            self.object = object
            self.organizationId = organizationId
            self.resultFiles = resultFiles
            self.status = status
            self.trainingFile = trainingFile
            self.seed = seed
            self.error = error
            self.fineTunedModel = fineTunedModel
            self.finishedAt = finishedAt
            self.trainedTokens = trainedTokens
            self.validationFile = validationFile
            self.integrations = integrations
            self.estimatedFinish = estimatedFinish
            self.method = method
            self.metadata = metadata
        }
    }
}

extension Microsoft.Azure.OpenAI.FineTuningJob.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.FineTuningJob.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "validating_files": .validatingFiles
            case "queued": .queued
            case "running": .running
            case "succeeded": .succeeded
            case "failed": .failed
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .validatingFiles: "validating_files"
        case .queued: "queued"
        case .running: "running"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.FineTuningJob {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fineTuningJob = "fine_tuning.job"
    }
}

extension Microsoft.Azure.OpenAI.FineTuningJob {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case validatingFiles
        case queued
        case running
        case succeeded
        case failed
        case cancelled
        case other(String)
    }
}
