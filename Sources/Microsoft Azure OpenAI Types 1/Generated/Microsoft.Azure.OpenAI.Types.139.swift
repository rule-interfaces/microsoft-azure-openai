public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuningIntegration: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.FineTuningIntegration.TypeValue
        public var wandb: Microsoft.Azure.OpenAI.FineTuningIntegrationWandb

        public init(wandb: Microsoft.Azure.OpenAI.FineTuningIntegrationWandb) {
            self.wandb = wandb
            self.type = .wandb
        }

        private init(type: Microsoft.Azure.OpenAI.FineTuningIntegration.TypeValue, wandb: Microsoft.Azure.OpenAI.FineTuningIntegrationWandb) {
            self.type = type
            self.wandb = wandb
        }
    }
}

extension Microsoft.Azure.OpenAI.FineTuningIntegration.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.FineTuningIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case wandb
    }
}
