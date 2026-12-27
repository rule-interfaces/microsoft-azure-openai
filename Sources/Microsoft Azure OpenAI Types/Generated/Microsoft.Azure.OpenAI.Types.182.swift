public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum RealtimeMCPError: Hashable, Sendable, JSON.Coded {
        indirect case realtimeMcpProtocolError(Microsoft.Azure.OpenAI.RealtimeMCPProtocolError)
        indirect case realtimeMcpToolExecutionError(Microsoft.Azure.OpenAI.RealtimeMCPToolExecutionError)
        indirect case realtimeMcphttpError(Microsoft.Azure.OpenAI.RealtimeMCPHTTPError)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.RealtimeMCPError {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("protocol_error") { return .realtimeMcpProtocolError(try Microsoft.Azure.OpenAI.RealtimeMCPProtocolError.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("http_error") { return .realtimeMcphttpError(try Microsoft.Azure.OpenAI.RealtimeMCPHTTPError.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool_execution_error") {
                    return .realtimeMcpToolExecutionError(try Microsoft.Azure.OpenAI.RealtimeMCPToolExecutionError.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .realtimeMcpProtocolError(let value): try Microsoft.Azure.OpenAI.RealtimeMCPProtocolError.coder.json(value)
                case .realtimeMcpToolExecutionError(let value): try Microsoft.Azure.OpenAI.RealtimeMCPToolExecutionError.coder.json(value)
                case .realtimeMcphttpError(let value): try Microsoft.Azure.OpenAI.RealtimeMCPHTTPError.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
