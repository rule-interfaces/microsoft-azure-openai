public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeSessionCreateResponse: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse.TypeValue
        public var id: String?
        public var object: String?
        public var expiresAt: Int64?
        public var include: [String]?
        public var model: String?
        public var outputModalities: [Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse.OutputModalities]?
        public var instructions: String?
        public var audio: Microsoft.Azure.OpenAI.RealtimeSessionCreateResponseAudio?
        public var tracing: Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse.Tracing?
        public var turnDetection: Microsoft.Azure.OpenAI.RealtimeSessionCreateResponseTurnDetection?
        public var tools: [Microsoft.Azure.OpenAI.RealtimeFunctionTool]?
        public var toolChoice: String?
        public var maxOutputTokens: Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse.MaxOutputTokens?

        public init(
            id: String? = nil,
            object: String? = nil,
            expiresAt: Int64? = nil,
            include: [String]? = nil,
            model: String? = nil,
            outputModalities: [Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse.OutputModalities]? = nil,
            instructions: String? = nil,
            audio: Microsoft.Azure.OpenAI.RealtimeSessionCreateResponseAudio? = nil,
            tracing: Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse.Tracing? = nil,
            turnDetection: Microsoft.Azure.OpenAI.RealtimeSessionCreateResponseTurnDetection? = nil,
            tools: [Microsoft.Azure.OpenAI.RealtimeFunctionTool]? = nil,
            toolChoice: String? = nil,
            maxOutputTokens: Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse.MaxOutputTokens? = nil
        ) {
            self.id = id
            self.object = object
            self.expiresAt = expiresAt
            self.include = include
            self.model = model
            self.outputModalities = outputModalities
            self.instructions = instructions
            self.audio = audio
            self.tracing = tracing
            self.turnDetection = turnDetection
            self.tools = tools
            self.toolChoice = toolChoice
            self.maxOutputTokens = maxOutputTokens
            self.type = .realtime
        }

        private init(
            type: Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse.TypeValue,
            id: String?,
            object: String?,
            expiresAt: Int64?,
            include: [String]?,
            model: String?,
            outputModalities: [Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse.OutputModalities]?,
            instructions: String?,
            audio: Microsoft.Azure.OpenAI.RealtimeSessionCreateResponseAudio?,
            tracing: Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse.Tracing?,
            turnDetection: Microsoft.Azure.OpenAI.RealtimeSessionCreateResponseTurnDetection?,
            tools: [Microsoft.Azure.OpenAI.RealtimeFunctionTool]?,
            toolChoice: String?,
            maxOutputTokens: Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse.MaxOutputTokens?
        ) {
            self.type = type
            self.id = id
            self.object = object
            self.expiresAt = expiresAt
            self.include = include
            self.model = model
            self.outputModalities = outputModalities
            self.instructions = instructions
            self.audio = audio
            self.tracing = tracing
            self.turnDetection = turnDetection
            self.tools = tools
            self.toolChoice = toolChoice
            self.maxOutputTokens = maxOutputTokens
        }
    }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse.OutputModalities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "audio": .audio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .audio: "audio"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse.Tracing {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("auto")].contains(json) { return .auto(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse.Tracing.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auto(let value): try String.coder.json(value)
                case .object(let value): try Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse.Tracing.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse.Tracing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var workflowName: String?
        public var groupId: String?
        public var metadata: JSON?

        public init(workflowName: String? = nil, groupId: String? = nil, metadata: JSON? = nil) {
            self.workflowName = workflowName
            self.groupId = groupId
            self.metadata = metadata
        }
    }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse.MaxOutputTokens {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("inf")].contains(json) { return .inf(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .inf(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse {
    public enum OutputModalities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case audio
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse {
    public enum Tracing: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case object(Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse.Tracing.Object)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse {
    public enum MaxOutputTokens: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case inf(String)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.RealtimeSessionCreateResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case realtime
    }
}
