public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGenTool: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ImageGenTool.TypeValue
        public var model: Microsoft.Azure.OpenAI.ImageGenTool.Model?
        public var quality: Microsoft.Azure.OpenAI.ImageGenTool.Quality?
        public var size: Microsoft.Azure.OpenAI.ImageGenTool.Size?
        public var outputFormat: Microsoft.Azure.OpenAI.ImageGenTool.OutputFormat?
        public var outputCompression: Int64?
        public var moderation: Microsoft.Azure.OpenAI.ImageGenTool.Moderation?
        public var background: Microsoft.Azure.OpenAI.ImageGenTool.Background?
        public var inputFidelity: Microsoft.Azure.OpenAI.ImageGenTool.InputFidelity?
        public var inputImageMask: Microsoft.Azure.OpenAI.ImageGenToolInputImageMask?
        public var partialImages: Int64?
        public var action: Microsoft.Azure.OpenAI.ImageGenTool.Action?

        public init(
            model: Microsoft.Azure.OpenAI.ImageGenTool.Model? = nil,
            quality: Microsoft.Azure.OpenAI.ImageGenTool.Quality? = nil,
            size: Microsoft.Azure.OpenAI.ImageGenTool.Size? = nil,
            outputFormat: Microsoft.Azure.OpenAI.ImageGenTool.OutputFormat? = nil,
            outputCompression: Int64? = nil,
            moderation: Microsoft.Azure.OpenAI.ImageGenTool.Moderation? = nil,
            background: Microsoft.Azure.OpenAI.ImageGenTool.Background? = nil,
            inputFidelity: Microsoft.Azure.OpenAI.ImageGenTool.InputFidelity? = nil,
            inputImageMask: Microsoft.Azure.OpenAI.ImageGenToolInputImageMask? = nil,
            partialImages: Int64? = nil,
            action: Microsoft.Azure.OpenAI.ImageGenTool.Action? = nil
        ) {
            self.model = model
            self.quality = quality
            self.size = size
            self.outputFormat = outputFormat
            self.outputCompression = outputCompression
            self.moderation = moderation
            self.background = background
            self.inputFidelity = inputFidelity
            self.inputImageMask = inputImageMask
            self.partialImages = partialImages
            self.action = action
            self.type = .imageGeneration
        }

        private init(
            type: Microsoft.Azure.OpenAI.ImageGenTool.TypeValue,
            model: Microsoft.Azure.OpenAI.ImageGenTool.Model?,
            quality: Microsoft.Azure.OpenAI.ImageGenTool.Quality?,
            size: Microsoft.Azure.OpenAI.ImageGenTool.Size?,
            outputFormat: Microsoft.Azure.OpenAI.ImageGenTool.OutputFormat?,
            outputCompression: Int64?,
            moderation: Microsoft.Azure.OpenAI.ImageGenTool.Moderation?,
            background: Microsoft.Azure.OpenAI.ImageGenTool.Background?,
            inputFidelity: Microsoft.Azure.OpenAI.ImageGenTool.InputFidelity?,
            inputImageMask: Microsoft.Azure.OpenAI.ImageGenToolInputImageMask?,
            partialImages: Int64?,
            action: Microsoft.Azure.OpenAI.ImageGenTool.Action?
        ) {
            self.type = type
            self.model = model
            self.quality = quality
            self.size = size
            self.outputFormat = outputFormat
            self.outputCompression = outputCompression
            self.moderation = moderation
            self.background = background
            self.inputFidelity = inputFidelity
            self.inputImageMask = inputImageMask
            self.partialImages = partialImages
            self.action = action
        }
    }
}

extension Microsoft.Azure.OpenAI.ImageGenTool.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ImageGenTool.Model.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gpt-image-1": .gptImage1
            case "gpt-image-1-mini": .gptImage1Mini
            case "gpt-image-1.5": .gptImage15
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gptImage1: "gpt-image-1"
        case .gptImage1Mini: "gpt-image-1-mini"
        case .gptImage15: "gpt-image-1.5"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ImageGenTool.Model {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("gpt-image-1"), .string("gpt-image-1-mini"), .string("gpt-image-1.5")].contains(json) {
                    return .choice(try Microsoft.Azure.OpenAI.ImageGenTool.Model.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try Microsoft.Azure.OpenAI.ImageGenTool.Model.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.ImageGenTool.Model {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gptImage1
        case gptImage1Mini
        case gptImage15
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.ImageGenTool.Quality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ImageGenTool.Size.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1024x1024": ._1024X1024
            case "1024x1536": ._1024X1536
            case "1536x1024": ._1536X1024
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1024X1024: "1024x1024"
        case ._1024X1536: "1024x1536"
        case ._1536X1024: "1536x1024"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ImageGenTool.Size {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("1024x1024"), .string("1024x1536"), .string("1536x1024"), .string("auto")].contains(json) {
                    return .choice(try Microsoft.Azure.OpenAI.ImageGenTool.Size.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try Microsoft.Azure.OpenAI.ImageGenTool.Size.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.ImageGenTool.Size {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1024X1024
        case _1024X1536
        case _1536X1024
        case auto
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.ImageGenTool.OutputFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "png": .png
            case "webp": .webp
            case "jpeg": .jpeg
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .png: "png"
        case .webp: "webp"
        case .jpeg: "jpeg"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ImageGenTool.Moderation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "low": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .low: "low"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ImageGenTool.Background {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "transparent": .transparent
            case "opaque": .opaque
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .transparent: "transparent"
        case .opaque: "opaque"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ImageGenTool.InputFidelity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "high": .high
            case "low": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .high: "high"
        case .low: "low"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ImageGenTool.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "generate": .generate
            case "edit": .edit
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .generate: "generate"
        case .edit: "edit"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ImageGenTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageGeneration = "image_generation"
    }
}

extension Microsoft.Azure.OpenAI.ImageGenTool {
    public enum Model: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(Microsoft.Azure.OpenAI.ImageGenTool.Model.Choice)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.ImageGenTool {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case auto
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.ImageGenTool {
    public enum Size: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(Microsoft.Azure.OpenAI.ImageGenTool.Size.Choice)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.ImageGenTool {
    public enum OutputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case png
        case webp
        case jpeg
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.ImageGenTool {
    public enum Moderation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case low
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.ImageGenTool {
    public enum Background: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case transparent
        case opaque
        case auto
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.ImageGenTool {
    public enum InputFidelity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case low
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.ImageGenTool {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case generate
        case edit
        case auto
        case other(String)
    }
}
