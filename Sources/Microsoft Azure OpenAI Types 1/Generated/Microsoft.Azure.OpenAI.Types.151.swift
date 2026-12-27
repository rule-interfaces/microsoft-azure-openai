public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchToolParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ApplyPatchToolParam.TypeValue

        public init() {
            self.type = .applyPatch
        }

        private init(type: Microsoft.Azure.OpenAI.ApplyPatchToolParam.TypeValue) {
            self.type = type
        }
    }
}

extension Microsoft.Azure.OpenAI.ApplyPatchToolParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ApplyPatchToolParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyPatch = "apply_patch"
    }
}
