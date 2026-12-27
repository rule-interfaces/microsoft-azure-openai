public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunGraderResponseMetadataErrors: Hashable, Sendable, JSON.Coded {
        public var formulaParseError: Bool
        public var sampleParseError: Bool
        public var truncatedObservationError: Bool
        public var unresponsiveRewardError: Bool
        public var invalidVariableError: Bool
        public var otherError: Bool
        public var pythonGraderServerError: Bool
        public var pythonGraderRuntimeError: Bool
        public var modelGraderServerError: Bool
        public var modelGraderRefusalError: Bool
        public var modelGraderParseError: Bool
        public var pythonGraderServerErrorType: String?
        public var pythonGraderRuntimeErrorDetails: String?
        public var modelGraderServerErrorDetails: String?

        public init(
            formulaParseError: Bool,
            sampleParseError: Bool,
            truncatedObservationError: Bool,
            unresponsiveRewardError: Bool,
            invalidVariableError: Bool,
            otherError: Bool,
            pythonGraderServerError: Bool,
            pythonGraderRuntimeError: Bool,
            modelGraderServerError: Bool,
            modelGraderRefusalError: Bool,
            modelGraderParseError: Bool,
            pythonGraderServerErrorType: String? = nil,
            pythonGraderRuntimeErrorDetails: String? = nil,
            modelGraderServerErrorDetails: String? = nil
        ) {
            self.formulaParseError = formulaParseError
            self.sampleParseError = sampleParseError
            self.truncatedObservationError = truncatedObservationError
            self.unresponsiveRewardError = unresponsiveRewardError
            self.invalidVariableError = invalidVariableError
            self.otherError = otherError
            self.pythonGraderServerError = pythonGraderServerError
            self.pythonGraderRuntimeError = pythonGraderRuntimeError
            self.modelGraderServerError = modelGraderServerError
            self.modelGraderRefusalError = modelGraderRefusalError
            self.modelGraderParseError = modelGraderParseError
            self.pythonGraderServerErrorType = pythonGraderServerErrorType
            self.pythonGraderRuntimeErrorDetails = pythonGraderRuntimeErrorDetails
            self.modelGraderServerErrorDetails = modelGraderServerErrorDetails
        }
    }
}
