public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentImageFileObjectImageFile: Hashable, Sendable, JSON.Coded {
        public var fileId: String
        public var detail: Microsoft.Azure.OpenAI.MessageContentImageFileObjectImageFile.Detail?

        public init(fileId: String, detail: Microsoft.Azure.OpenAI.MessageContentImageFileObjectImageFile.Detail? = nil) {
            self.fileId = fileId
            self.detail = detail
        }
    }
}

extension Microsoft.Azure.OpenAI.MessageContentImageFileObjectImageFile.Detail {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "low": .low
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .low: "low"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.MessageContentImageFileObjectImageFile {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case low
        case high
        case other(String)
    }
}
