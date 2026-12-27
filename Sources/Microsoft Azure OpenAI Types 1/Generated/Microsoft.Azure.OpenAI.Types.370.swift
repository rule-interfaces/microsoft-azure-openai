public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionAndCustomToolCallOutputInputFileContent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.FunctionAndCustomToolCallOutputInputFileContent.TypeValue
        public var fileId: String?
        public var filename: String?
        public var fileData: String?
        public var fileUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var detail: Microsoft.Azure.OpenAI.FunctionAndCustomToolCallOutputInputFileContent.Detail?

        public init(
            fileId: String? = nil,
            filename: String? = nil,
            fileData: String? = nil,
            fileUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            detail: Microsoft.Azure.OpenAI.FunctionAndCustomToolCallOutputInputFileContent.Detail? = nil
        ) {
            self.fileId = fileId
            self.filename = filename
            self.fileData = fileData
            self.fileUrl = fileUrl
            self.detail = detail
            self.type = .inputFile
        }

        private init(
            type: Microsoft.Azure.OpenAI.FunctionAndCustomToolCallOutputInputFileContent.TypeValue,
            fileId: String?,
            filename: String?,
            fileData: String?,
            fileUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            detail: Microsoft.Azure.OpenAI.FunctionAndCustomToolCallOutputInputFileContent.Detail?
        ) {
            self.type = type
            self.fileId = fileId
            self.filename = filename
            self.fileData = fileData
            self.fileUrl = fileUrl
            self.detail = detail
        }
    }
}

extension Microsoft.Azure.OpenAI.FunctionAndCustomToolCallOutputInputFileContent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.FunctionAndCustomToolCallOutputInputFileContent.Detail {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.FunctionAndCustomToolCallOutputInputFileContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputFile = "input_file"
    }
}

extension Microsoft.Azure.OpenAI.FunctionAndCustomToolCallOutputInputFileContent {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case high
        case other(String)
    }
}
