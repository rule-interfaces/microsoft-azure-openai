public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFineTuningJobRequestIntegrationsWandb: Hashable, Sendable, JSON.Coded {
        public var project: String
        public var name: String?
        public var entity: String?
        public var tags: [String]?

        public init(project: String, name: String? = nil, entity: String? = nil, tags: [String]? = nil) {
            self.project = project
            self.name = name
            self.entity = entity
            self.tags = tags
        }
    }
}

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuneSupervisedMethod: Hashable, Sendable, JSON.Coded {
        public var hyperparameters: Microsoft.Azure.OpenAI.FineTuneSupervisedHyperparameters?

        public init(hyperparameters: Microsoft.Azure.OpenAI.FineTuneSupervisedHyperparameters? = nil) {
            self.hyperparameters = hyperparameters
        }
    }
}
