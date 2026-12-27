public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum ComputerAction: Hashable, Sendable, JSON.Coded {
        indirect case clickParam(Microsoft.Azure.OpenAI.ClickParam)
        indirect case doubleClickAction(Microsoft.Azure.OpenAI.DoubleClickAction)
        indirect case dragParam(Microsoft.Azure.OpenAI.DragParam)
        indirect case keyPressAction(Microsoft.Azure.OpenAI.KeyPressAction)
        indirect case moveParam(Microsoft.Azure.OpenAI.MoveParam)
        indirect case screenshotParam(Microsoft.Azure.OpenAI.ScreenshotParam)
        indirect case scrollParam(Microsoft.Azure.OpenAI.ScrollParam)
        indirect case typeParam(Microsoft.Azure.OpenAI.TypeParam)
        indirect case waitParam(Microsoft.Azure.OpenAI.WaitParam)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.ComputerAction {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("scroll") { return .scrollParam(try Microsoft.Azure.OpenAI.ScrollParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("click") { return .clickParam(try Microsoft.Azure.OpenAI.ClickParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("double_click") { return .doubleClickAction(try Microsoft.Azure.OpenAI.DoubleClickAction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("move") { return .moveParam(try Microsoft.Azure.OpenAI.MoveParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("drag") { return .dragParam(try Microsoft.Azure.OpenAI.DragParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("keypress") { return .keyPressAction(try Microsoft.Azure.OpenAI.KeyPressAction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("type") { return .typeParam(try Microsoft.Azure.OpenAI.TypeParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("screenshot") { return .screenshotParam(try Microsoft.Azure.OpenAI.ScreenshotParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("wait") { return .waitParam(try Microsoft.Azure.OpenAI.WaitParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .clickParam(let value): try Microsoft.Azure.OpenAI.ClickParam.coder.json(value)
                case .doubleClickAction(let value): try Microsoft.Azure.OpenAI.DoubleClickAction.coder.json(value)
                case .dragParam(let value): try Microsoft.Azure.OpenAI.DragParam.coder.json(value)
                case .keyPressAction(let value): try Microsoft.Azure.OpenAI.KeyPressAction.coder.json(value)
                case .moveParam(let value): try Microsoft.Azure.OpenAI.MoveParam.coder.json(value)
                case .screenshotParam(let value): try Microsoft.Azure.OpenAI.ScreenshotParam.coder.json(value)
                case .scrollParam(let value): try Microsoft.Azure.OpenAI.ScrollParam.coder.json(value)
                case .typeParam(let value): try Microsoft.Azure.OpenAI.TypeParam.coder.json(value)
                case .waitParam(let value): try Microsoft.Azure.OpenAI.WaitParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
