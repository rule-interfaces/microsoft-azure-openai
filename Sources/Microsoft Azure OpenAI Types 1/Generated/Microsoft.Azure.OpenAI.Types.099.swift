public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputItemCustomToolCall: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.InputItemCustomToolCall.TypeValue
        public var callId: String
        public var name: String
        public var input: String
        public var id: String?
        public var namespace: String?

        public init(callId: String, name: String, input: String, id: String? = nil, namespace: String? = nil) {
            self.callId = callId
            self.name = name
            self.input = input
            self.id = id
            self.namespace = namespace
            self.type = .customToolCall
        }

        private init(type: Microsoft.Azure.OpenAI.InputItemCustomToolCall.TypeValue, callId: String, name: String, input: String, id: String?, namespace: String?) {
            self.type = type
            self.callId = callId
            self.name = name
            self.input = input
            self.id = id
            self.namespace = namespace
        }
    }
}

extension Microsoft.Azure.OpenAI.InputItemCustomToolCall.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.InputItemCustomToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customToolCall = "custom_tool_call"
    }
}
