public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuneDPOMethod: Hashable, Sendable, JSON.Coded {
        public var hyperparameters: Microsoft.Azure.OpenAI.FineTuneDPOHyperparameters?

        public init(hyperparameters: Microsoft.Azure.OpenAI.FineTuneDPOHyperparameters? = nil) {
            self.hyperparameters = hyperparameters
        }
    }
}

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuningJobError: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var param: String?

        public init(code: String, message: String, param: String? = nil) {
            self.code = code
            self.message = message
            self.param = param
        }
    }
}
