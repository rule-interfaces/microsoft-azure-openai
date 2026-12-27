public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFineTuningJobRequestIntegrations: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.CreateFineTuningJobRequestIntegrations.TypeValue
        public var wandb: Microsoft.Azure.OpenAI.CreateFineTuningJobRequestIntegrationsWandb

        public init(wandb: Microsoft.Azure.OpenAI.CreateFineTuningJobRequestIntegrationsWandb) {
            self.wandb = wandb
            self.type = .wandb
        }

        private init(type: Microsoft.Azure.OpenAI.CreateFineTuningJobRequestIntegrations.TypeValue, wandb: Microsoft.Azure.OpenAI.CreateFineTuningJobRequestIntegrationsWandb) {
            self.type = type
            self.wandb = wandb
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateFineTuningJobRequestIntegrations.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.CreateFineTuningJobRequestIntegrations {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case wandb
    }
}
