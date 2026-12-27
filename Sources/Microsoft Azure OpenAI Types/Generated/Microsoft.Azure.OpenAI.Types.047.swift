public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum Tool: Hashable, Sendable, JSON.Coded {
        indirect case codeInterpreterTool(Microsoft.Azure.OpenAI.CodeInterpreterTool)
        indirect case functionTool(Microsoft.Azure.OpenAI.FunctionTool)
        indirect case fileSearchTool(Microsoft.Azure.OpenAI.FileSearchTool)
        indirect case computerUsePreviewTool(Microsoft.Azure.OpenAI.ComputerUsePreviewTool)
        indirect case webSearchTool(Microsoft.Azure.OpenAI.WebSearchTool)
        indirect case mcpTool(Microsoft.Azure.OpenAI.MCPTool)
        indirect case imageGenTool(Microsoft.Azure.OpenAI.ImageGenTool)
        indirect case localShellToolParam(Microsoft.Azure.OpenAI.LocalShellToolParam)
        indirect case functionShellToolParam(Microsoft.Azure.OpenAI.FunctionShellToolParam)
        indirect case customToolParam(Microsoft.Azure.OpenAI.CustomToolParam)
        indirect case webSearchPreviewTool(Microsoft.Azure.OpenAI.WebSearchPreviewTool)
        indirect case applyPatchToolParam(Microsoft.Azure.OpenAI.ApplyPatchToolParam)
        indirect case computerTool(Microsoft.Azure.OpenAI.ComputerTool)
        indirect case namespaceToolParam(Microsoft.Azure.OpenAI.NamespaceToolParam)
        indirect case toolSearchToolParam(Microsoft.Azure.OpenAI.ToolSearchToolParam)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.Tool {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("computer_use_preview") { return .computerUsePreviewTool(try Microsoft.Azure.OpenAI.ComputerUsePreviewTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("namespace") { return .namespaceToolParam(try Microsoft.Azure.OpenAI.NamespaceToolParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code_interpreter") { return .codeInterpreterTool(try Microsoft.Azure.OpenAI.CodeInterpreterTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function") { return .functionTool(try Microsoft.Azure.OpenAI.FunctionTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_search") { return .fileSearchTool(try Microsoft.Azure.OpenAI.FileSearchTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp") { return .mcpTool(try Microsoft.Azure.OpenAI.MCPTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom") { return .customToolParam(try Microsoft.Azure.OpenAI.CustomToolParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_search") { return .webSearchTool(try Microsoft.Azure.OpenAI.WebSearchTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_generation") { return .imageGenTool(try Microsoft.Azure.OpenAI.ImageGenTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("local_shell") { return .localShellToolParam(try Microsoft.Azure.OpenAI.LocalShellToolParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("shell") { return .functionShellToolParam(try Microsoft.Azure.OpenAI.FunctionShellToolParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_search_preview") { return .webSearchPreviewTool(try Microsoft.Azure.OpenAI.WebSearchPreviewTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("apply_patch") { return .applyPatchToolParam(try Microsoft.Azure.OpenAI.ApplyPatchToolParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("computer") { return .computerTool(try Microsoft.Azure.OpenAI.ComputerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool_search") { return .toolSearchToolParam(try Microsoft.Azure.OpenAI.ToolSearchToolParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .codeInterpreterTool(let value): try Microsoft.Azure.OpenAI.CodeInterpreterTool.coder.json(value)
                case .functionTool(let value): try Microsoft.Azure.OpenAI.FunctionTool.coder.json(value)
                case .fileSearchTool(let value): try Microsoft.Azure.OpenAI.FileSearchTool.coder.json(value)
                case .computerUsePreviewTool(let value): try Microsoft.Azure.OpenAI.ComputerUsePreviewTool.coder.json(value)
                case .webSearchTool(let value): try Microsoft.Azure.OpenAI.WebSearchTool.coder.json(value)
                case .mcpTool(let value): try Microsoft.Azure.OpenAI.MCPTool.coder.json(value)
                case .imageGenTool(let value): try Microsoft.Azure.OpenAI.ImageGenTool.coder.json(value)
                case .localShellToolParam(let value): try Microsoft.Azure.OpenAI.LocalShellToolParam.coder.json(value)
                case .functionShellToolParam(let value): try Microsoft.Azure.OpenAI.FunctionShellToolParam.coder.json(value)
                case .customToolParam(let value): try Microsoft.Azure.OpenAI.CustomToolParam.coder.json(value)
                case .webSearchPreviewTool(let value): try Microsoft.Azure.OpenAI.WebSearchPreviewTool.coder.json(value)
                case .applyPatchToolParam(let value): try Microsoft.Azure.OpenAI.ApplyPatchToolParam.coder.json(value)
                case .computerTool(let value): try Microsoft.Azure.OpenAI.ComputerTool.coder.json(value)
                case .namespaceToolParam(let value): try Microsoft.Azure.OpenAI.NamespaceToolParam.coder.json(value)
                case .toolSearchToolParam(let value): try Microsoft.Azure.OpenAI.ToolSearchToolParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
