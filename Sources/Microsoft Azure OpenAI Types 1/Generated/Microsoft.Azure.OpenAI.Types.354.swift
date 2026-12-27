public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScreenshotParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ScreenshotParam.TypeValue

        public init() {
            self.type = .screenshot
        }

        private init(type: Microsoft.Azure.OpenAI.ScreenshotParam.TypeValue) {
            self.type = type
        }
    }
}

extension Microsoft.Azure.OpenAI.ScreenshotParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ScreenshotParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case screenshot
    }
}
