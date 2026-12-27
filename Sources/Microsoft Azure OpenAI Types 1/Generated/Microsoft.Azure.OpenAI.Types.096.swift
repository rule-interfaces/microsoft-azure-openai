public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputItemApplyPatchToolCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.InputItemApplyPatchToolCallOutputItemParam.TypeValue
        public var callId: String
        public var status: Microsoft.Azure.OpenAI.InputItemApplyPatchToolCallOutputItemParam.Status
        public var id: String?
        public var output: String?

        public init(callId: String, status: Microsoft.Azure.OpenAI.InputItemApplyPatchToolCallOutputItemParam.Status, id: String? = nil, output: String? = nil) {
            self.callId = callId
            self.status = status
            self.id = id
            self.output = output
            self.type = .applyPatchCallOutput
        }

        private init(
            type: Microsoft.Azure.OpenAI.InputItemApplyPatchToolCallOutputItemParam.TypeValue,
            callId: String,
            status: Microsoft.Azure.OpenAI.InputItemApplyPatchToolCallOutputItemParam.Status,
            id: String?,
            output: String?
        ) {
            self.type = type
            self.callId = callId
            self.status = status
            self.id = id
            self.output = output
        }
    }
}

extension Microsoft.Azure.OpenAI.InputItemApplyPatchToolCallOutputItemParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.InputItemApplyPatchToolCallOutputItemParam.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.InputItemApplyPatchToolCallOutputItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyPatchCallOutput = "apply_patch_call_output"
    }
}

extension Microsoft.Azure.OpenAI.InputItemApplyPatchToolCallOutputItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case failed
        case other(String)
    }
}
