public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomToolParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.CustomToolParam.TypeValue
        public var name: String
        public var description: String?
        public var format: Microsoft.Azure.OpenAI.CustomToolParamFormat?
        public var deferLoading: Bool?

        public init(name: String, description: String? = nil, format: Microsoft.Azure.OpenAI.CustomToolParamFormat? = nil, deferLoading: Bool? = nil) {
            self.name = name
            self.description = description
            self.format = format
            self.deferLoading = deferLoading
            self.type = .custom
        }

        private init(type: Microsoft.Azure.OpenAI.CustomToolParam.TypeValue, name: String, description: String?, format: Microsoft.Azure.OpenAI.CustomToolParamFormat?, deferLoading: Bool?) {
            self.type = type
            self.name = name
            self.description = description
            self.format = format
            self.deferLoading = deferLoading
        }
    }
}

extension Microsoft.Azure.OpenAI.CustomToolParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.CustomToolParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
