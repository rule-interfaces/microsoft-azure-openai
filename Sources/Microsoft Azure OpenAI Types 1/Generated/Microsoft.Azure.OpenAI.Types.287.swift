public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuningJobCheckpointMetrics: Hashable, Sendable, JSON.Coded {
        public var step: Double?
        public var trainLoss: Double?
        public var trainMeanTokenAccuracy: Double?
        public var validLoss: Double?
        public var validMeanTokenAccuracy: Double?
        public var fullValidLoss: Double?
        public var fullValidMeanTokenAccuracy: Double?

        public init(
            step: Double? = nil,
            trainLoss: Double? = nil,
            trainMeanTokenAccuracy: Double? = nil,
            validLoss: Double? = nil,
            validMeanTokenAccuracy: Double? = nil,
            fullValidLoss: Double? = nil,
            fullValidMeanTokenAccuracy: Double? = nil
        ) {
            self.step = step
            self.trainLoss = trainLoss
            self.trainMeanTokenAccuracy = trainMeanTokenAccuracy
            self.validLoss = validLoss
            self.validMeanTokenAccuracy = validMeanTokenAccuracy
            self.fullValidLoss = fullValidLoss
            self.fullValidMeanTokenAccuracy = fullValidMeanTokenAccuracy
        }
    }
}
