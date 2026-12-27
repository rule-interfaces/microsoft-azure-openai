public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DragParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.DragParam.TypeValue
        public var path: [Microsoft.Azure.OpenAI.CoordParam]
        public var keys: [String]?

        public init(path: [Microsoft.Azure.OpenAI.CoordParam], keys: [String]? = nil) {
            self.path = path
            self.keys = keys
            self.type = .drag
        }

        private init(type: Microsoft.Azure.OpenAI.DragParam.TypeValue, path: [Microsoft.Azure.OpenAI.CoordParam], keys: [String]?) {
            self.type = type
            self.path = path
            self.keys = keys
        }
    }
}

extension Microsoft.Azure.OpenAI.DragParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.DragParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case drag
    }
}
