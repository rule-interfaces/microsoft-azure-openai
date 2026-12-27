public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalJsonlFileContentSource: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.EvalJsonlFileContentSource.TypeValue
        public var content: [Microsoft.Azure.OpenAI.EvalJsonlFileContentSourceContent]

        public init(content: [Microsoft.Azure.OpenAI.EvalJsonlFileContentSourceContent]) {
            self.content = content
            self.type = .fileContent
        }

        private init(type: Microsoft.Azure.OpenAI.EvalJsonlFileContentSource.TypeValue, content: [Microsoft.Azure.OpenAI.EvalJsonlFileContentSourceContent]) {
            self.type = type
            self.content = content
        }
    }
}

extension Microsoft.Azure.OpenAI.EvalJsonlFileContentSource.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.EvalJsonlFileContentSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileContent = "file_content"
    }
}
