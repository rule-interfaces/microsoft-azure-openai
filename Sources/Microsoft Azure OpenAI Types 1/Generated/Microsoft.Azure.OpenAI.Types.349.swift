public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClickParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ClickParam.TypeValue
        public var button: Microsoft.Azure.OpenAI.ClickParam.Button
        public var x: Int64
        public var y: Int64
        public var keys: [String]?

        public init(button: Microsoft.Azure.OpenAI.ClickParam.Button, x: Int64, y: Int64, keys: [String]? = nil) {
            self.button = button
            self.x = x
            self.y = y
            self.keys = keys
            self.type = .click
        }

        private init(type: Microsoft.Azure.OpenAI.ClickParam.TypeValue, button: Microsoft.Azure.OpenAI.ClickParam.Button, x: Int64, y: Int64, keys: [String]?) {
            self.type = type
            self.button = button
            self.x = x
            self.y = y
            self.keys = keys
        }
    }
}

extension Microsoft.Azure.OpenAI.ClickParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ClickParam.Button {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "left": .left
            case "right": .right
            case "wheel": .wheel
            case "back": .back
            case "forward": .forward
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .left: "left"
        case .right: "right"
        case .wheel: "wheel"
        case .back: "back"
        case .forward: "forward"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ClickParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case click
    }
}

extension Microsoft.Azure.OpenAI.ClickParam {
    public enum Button: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case right
        case wheel
        case back
        case forward
        case other(String)
    }
}
