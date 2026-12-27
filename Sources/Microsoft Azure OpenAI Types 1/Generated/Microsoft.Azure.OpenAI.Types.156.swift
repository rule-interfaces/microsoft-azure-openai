public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpecificApplyPatchParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.SpecificApplyPatchParam.TypeValue

        public init() {
            self.type = .applyPatch
        }

        private init(type: Microsoft.Azure.OpenAI.SpecificApplyPatchParam.TypeValue) {
            self.type = type
        }
    }
}

extension Microsoft.Azure.OpenAI.SpecificApplyPatchParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.SpecificApplyPatchParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyPatch = "apply_patch"
    }
}
