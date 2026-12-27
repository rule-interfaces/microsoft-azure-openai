public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemResourceApplyPatchToolCallOutput: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ItemResourceApplyPatchToolCallOutput.TypeValue
        public var id: String
        public var callId: String
        public var status: Microsoft.Azure.OpenAI.ItemResourceApplyPatchToolCallOutput.Status
        public var output: String?
        public var createdBy: String?

        public init(id: String, callId: String, status: Microsoft.Azure.OpenAI.ItemResourceApplyPatchToolCallOutput.Status, output: String? = nil, createdBy: String? = nil) {
            self.id = id
            self.callId = callId
            self.status = status
            self.output = output
            self.createdBy = createdBy
            self.type = .applyPatchCallOutput
        }

        private init(
            type: Microsoft.Azure.OpenAI.ItemResourceApplyPatchToolCallOutput.TypeValue,
            id: String,
            callId: String,
            status: Microsoft.Azure.OpenAI.ItemResourceApplyPatchToolCallOutput.Status,
            output: String?,
            createdBy: String?
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.status = status
            self.output = output
            self.createdBy = createdBy
        }
    }
}

extension Microsoft.Azure.OpenAI.ItemResourceApplyPatchToolCallOutput.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ItemResourceApplyPatchToolCallOutput.Status {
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

extension Microsoft.Azure.OpenAI.ItemResourceApplyPatchToolCallOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyPatchCallOutput = "apply_patch_call_output"
    }
}

extension Microsoft.Azure.OpenAI.ItemResourceApplyPatchToolCallOutput {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case failed
        case other(String)
    }
}
