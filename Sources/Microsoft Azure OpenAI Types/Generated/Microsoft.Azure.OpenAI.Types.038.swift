public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPTool: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.MCPTool.TypeValue
        public var serverLabel: String
        public var serverUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var connectorId: Microsoft.Azure.OpenAI.MCPTool.ConnectorId?
        public var authorization: String?
        public var serverDescription: String?
        public var headers: JSON?
        public var allowedTools: Microsoft.Azure.OpenAI.MCPTool.AllowedTools?
        public var requireApproval: Microsoft.Azure.OpenAI.MCPTool.RequireApproval?
        public var deferLoading: Bool?

        public init(
            serverLabel: String,
            serverUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            connectorId: Microsoft.Azure.OpenAI.MCPTool.ConnectorId? = nil,
            authorization: String? = nil,
            serverDescription: String? = nil,
            headers: JSON? = nil,
            allowedTools: Microsoft.Azure.OpenAI.MCPTool.AllowedTools? = nil,
            requireApproval: Microsoft.Azure.OpenAI.MCPTool.RequireApproval? = nil,
            deferLoading: Bool? = nil
        ) {
            self.serverLabel = serverLabel
            self.serverUrl = serverUrl
            self.connectorId = connectorId
            self.authorization = authorization
            self.serverDescription = serverDescription
            self.headers = headers
            self.allowedTools = allowedTools
            self.requireApproval = requireApproval
            self.deferLoading = deferLoading
            self.type = .mcp
        }

        private init(
            type: Microsoft.Azure.OpenAI.MCPTool.TypeValue,
            serverLabel: String,
            serverUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            connectorId: Microsoft.Azure.OpenAI.MCPTool.ConnectorId?,
            authorization: String?,
            serverDescription: String?,
            headers: JSON?,
            allowedTools: Microsoft.Azure.OpenAI.MCPTool.AllowedTools?,
            requireApproval: Microsoft.Azure.OpenAI.MCPTool.RequireApproval?,
            deferLoading: Bool?
        ) {
            self.type = type
            self.serverLabel = serverLabel
            self.serverUrl = serverUrl
            self.connectorId = connectorId
            self.authorization = authorization
            self.serverDescription = serverDescription
            self.headers = headers
            self.allowedTools = allowedTools
            self.requireApproval = requireApproval
            self.deferLoading = deferLoading
        }
    }
}

extension Microsoft.Azure.OpenAI.MCPTool.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.MCPTool.ConnectorId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "connector_dropbox": .connectorDropbox
            case "connector_gmail": .connectorGmail
            case "connector_googlecalendar": .connectorGooglecalendar
            case "connector_googledrive": .connectorGoogledrive
            case "connector_microsoftteams": .connectorMicrosoftteams
            case "connector_outlookcalendar": .connectorOutlookcalendar
            case "connector_outlookemail": .connectorOutlookemail
            case "connector_sharepoint": .connectorSharepoint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .connectorDropbox: "connector_dropbox"
        case .connectorGmail: "connector_gmail"
        case .connectorGooglecalendar: "connector_googlecalendar"
        case .connectorGoogledrive: "connector_googledrive"
        case .connectorMicrosoftteams: "connector_microsoftteams"
        case .connectorOutlookcalendar: "connector_outlookcalendar"
        case .connectorOutlookemail: "connector_outlookemail"
        case .connectorSharepoint: "connector_sharepoint"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.MCPTool.AllowedTools {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isObject { return .mcpToolFilter(try Microsoft.Azure.OpenAI.MCPToolFilter.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .mcpToolFilter(let value): try Microsoft.Azure.OpenAI.MCPToolFilter.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.MCPTool.RequireApproval.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "always": .always
            case "never": .never
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .always: "always"
        case .never: "never"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.MCPTool.RequireApproval {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("always"), .string("never")].contains(json) { return .choice(try Microsoft.Azure.OpenAI.MCPTool.RequireApproval.Choice.coder.parse(json: json)) }
                if json.isObject { return .mcpToolRequireApproval(try Microsoft.Azure.OpenAI.MCPToolRequireApproval.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .mcpToolRequireApproval(let value): try Microsoft.Azure.OpenAI.MCPToolRequireApproval.coder.json(value)
                case .choice(let value): try Microsoft.Azure.OpenAI.MCPTool.RequireApproval.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.MCPTool.RequireApproval {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case always
        case never
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.MCPTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcp
    }
}

extension Microsoft.Azure.OpenAI.MCPTool {
    public enum ConnectorId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connectorDropbox
        case connectorGmail
        case connectorGooglecalendar
        case connectorGoogledrive
        case connectorMicrosoftteams
        case connectorOutlookcalendar
        case connectorOutlookemail
        case connectorSharepoint
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.MCPTool {
    public enum AllowedTools: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case mcpToolFilter(Microsoft.Azure.OpenAI.MCPToolFilter)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.MCPTool {
    public enum RequireApproval: Hashable, Sendable, JSON.Coded {
        indirect case mcpToolRequireApproval(Microsoft.Azure.OpenAI.MCPToolRequireApproval)
        indirect case choice(Microsoft.Azure.OpenAI.MCPTool.RequireApproval.Choice)
        case other(JSON)
    }
}
