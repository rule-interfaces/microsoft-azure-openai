public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStoreFileObjectLastError: Hashable, Sendable, JSON.Coded {
        public var code: Microsoft.Azure.OpenAI.VectorStoreFileObjectLastError.Code
        public var message: String

        public init(code: Microsoft.Azure.OpenAI.VectorStoreFileObjectLastError.Code, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Microsoft.Azure.OpenAI.VectorStoreFileObjectLastError.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "server_error": .serverError
            case "unsupported_file": .unsupportedFile
            case "invalid_file": .invalidFile
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serverError: "server_error"
        case .unsupportedFile: "unsupported_file"
        case .invalidFile: "invalid_file"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.VectorStoreFileObjectLastError {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serverError
        case unsupportedFile
        case invalidFile
        case other(String)
    }
}
