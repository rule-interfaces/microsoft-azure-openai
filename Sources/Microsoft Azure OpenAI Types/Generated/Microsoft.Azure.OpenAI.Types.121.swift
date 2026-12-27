public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum ItemResource: Hashable, Sendable, JSON.Coded {
        indirect case itemResourceInputMessage(Microsoft.Azure.OpenAI.ItemResourceInputMessage)
        indirect case itemResourceOutputMessage(Microsoft.Azure.OpenAI.ItemResourceOutputMessage)
        indirect case itemResourceFileSearchToolCall(Microsoft.Azure.OpenAI.ItemResourceFileSearchToolCall)
        indirect case itemResourceComputerToolCall(Microsoft.Azure.OpenAI.ItemResourceComputerToolCall)
        indirect case itemResourceComputerToolCallOutput(Microsoft.Azure.OpenAI.ItemResourceComputerToolCallOutput)
        indirect case itemResourceWebSearchToolCall(Microsoft.Azure.OpenAI.ItemResourceWebSearchToolCall)
        indirect case itemResourceFunctionToolCall(Microsoft.Azure.OpenAI.ItemResourceFunctionToolCall)
        indirect case itemResourceFunctionToolCallOutput(Microsoft.Azure.OpenAI.ItemResourceFunctionToolCallOutput)
        indirect case itemResourceToolSearchCall(Microsoft.Azure.OpenAI.ItemResourceToolSearchCall)
        indirect case itemResourceToolSearchOutput(Microsoft.Azure.OpenAI.ItemResourceToolSearchOutput)
        indirect case itemResourceReasoningItem(Microsoft.Azure.OpenAI.ItemResourceReasoningItem)
        indirect case itemResourceCompactionBody(Microsoft.Azure.OpenAI.ItemResourceCompactionBody)
        indirect case itemResourceImageGenToolCall(Microsoft.Azure.OpenAI.ItemResourceImageGenToolCall)
        indirect case itemResourceCodeInterpreterToolCall(Microsoft.Azure.OpenAI.ItemResourceCodeInterpreterToolCall)
        indirect case itemResourceLocalShellToolCall(Microsoft.Azure.OpenAI.ItemResourceLocalShellToolCall)
        indirect case itemResourceLocalShellToolCallOutput(Microsoft.Azure.OpenAI.ItemResourceLocalShellToolCallOutput)
        indirect case itemResourceFunctionShellCall(Microsoft.Azure.OpenAI.ItemResourceFunctionShellCall)
        indirect case itemResourceFunctionShellCallOutput(Microsoft.Azure.OpenAI.ItemResourceFunctionShellCallOutput)
        indirect case itemResourceApplyPatchToolCall(Microsoft.Azure.OpenAI.ItemResourceApplyPatchToolCall)
        indirect case itemResourceApplyPatchToolCallOutput(Microsoft.Azure.OpenAI.ItemResourceApplyPatchToolCallOutput)
        indirect case itemResourceMcpListTools(Microsoft.Azure.OpenAI.ItemResourceMcpListTools)
        indirect case itemResourceMcpApprovalRequest(Microsoft.Azure.OpenAI.ItemResourceMcpApprovalRequest)
        indirect case itemResourceMcpApprovalResponseResource(Microsoft.Azure.OpenAI.ItemResourceMcpApprovalResponseResource)
        indirect case itemResourceMcpToolCall(Microsoft.Azure.OpenAI.ItemResourceMcpToolCall)
        indirect case itemResourceCustomToolCallResource(Microsoft.Azure.OpenAI.ItemResourceCustomToolCallResource)
        indirect case itemResourceCustomToolCallOutputResource(Microsoft.Azure.OpenAI.ItemResourceCustomToolCallOutputResource)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.ItemResource {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("output_message") && json["role"] == .string("assistant") {
                    return .itemResourceOutputMessage(try Microsoft.Azure.OpenAI.ItemResourceOutputMessage.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("computer_call") { return .itemResourceComputerToolCall(try Microsoft.Azure.OpenAI.ItemResourceComputerToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function_call") { return .itemResourceFunctionToolCall(try Microsoft.Azure.OpenAI.ItemResourceFunctionToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool_search_call") { return .itemResourceToolSearchCall(try Microsoft.Azure.OpenAI.ItemResourceToolSearchCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool_search_output") {
                    return .itemResourceToolSearchOutput(try Microsoft.Azure.OpenAI.ItemResourceToolSearchOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("local_shell_call") {
                    return .itemResourceLocalShellToolCall(try Microsoft.Azure.OpenAI.ItemResourceLocalShellToolCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("shell_call") { return .itemResourceFunctionShellCall(try Microsoft.Azure.OpenAI.ItemResourceFunctionShellCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("shell_call_output") {
                    return .itemResourceFunctionShellCallOutput(try Microsoft.Azure.OpenAI.ItemResourceFunctionShellCallOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("apply_patch_call") {
                    return .itemResourceApplyPatchToolCall(try Microsoft.Azure.OpenAI.ItemResourceApplyPatchToolCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("mcp_approval_request") {
                    return .itemResourceMcpApprovalRequest(try Microsoft.Azure.OpenAI.ItemResourceMcpApprovalRequest.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("mcp_call") { return .itemResourceMcpToolCall(try Microsoft.Azure.OpenAI.ItemResourceMcpToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom_tool_call") {
                    return .itemResourceCustomToolCallResource(try Microsoft.Azure.OpenAI.ItemResourceCustomToolCallResource.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("message") { return .itemResourceInputMessage(try Microsoft.Azure.OpenAI.ItemResourceInputMessage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_search_call") {
                    return .itemResourceFileSearchToolCall(try Microsoft.Azure.OpenAI.ItemResourceFileSearchToolCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("computer_call_output") {
                    return .itemResourceComputerToolCallOutput(try Microsoft.Azure.OpenAI.ItemResourceComputerToolCallOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("web_search_call") {
                    return .itemResourceWebSearchToolCall(try Microsoft.Azure.OpenAI.ItemResourceWebSearchToolCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("function_call_output") {
                    return .itemResourceFunctionToolCallOutput(try Microsoft.Azure.OpenAI.ItemResourceFunctionToolCallOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("code_interpreter_call") {
                    return .itemResourceCodeInterpreterToolCall(try Microsoft.Azure.OpenAI.ItemResourceCodeInterpreterToolCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("apply_patch_call_output") {
                    return .itemResourceApplyPatchToolCallOutput(try Microsoft.Azure.OpenAI.ItemResourceApplyPatchToolCallOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("mcp_list_tools") { return .itemResourceMcpListTools(try Microsoft.Azure.OpenAI.ItemResourceMcpListTools.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_approval_response") {
                    return .itemResourceMcpApprovalResponseResource(try Microsoft.Azure.OpenAI.ItemResourceMcpApprovalResponseResource.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("custom_tool_call_output") {
                    return .itemResourceCustomToolCallOutputResource(try Microsoft.Azure.OpenAI.ItemResourceCustomToolCallOutputResource.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("reasoning") { return .itemResourceReasoningItem(try Microsoft.Azure.OpenAI.ItemResourceReasoningItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("compaction") { return .itemResourceCompactionBody(try Microsoft.Azure.OpenAI.ItemResourceCompactionBody.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_generation_call") {
                    return .itemResourceImageGenToolCall(try Microsoft.Azure.OpenAI.ItemResourceImageGenToolCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("local_shell_call_output") {
                    return .itemResourceLocalShellToolCallOutput(try Microsoft.Azure.OpenAI.ItemResourceLocalShellToolCallOutput.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .itemResourceInputMessage(let value): try Microsoft.Azure.OpenAI.ItemResourceInputMessage.coder.json(value)
                case .itemResourceOutputMessage(let value): try Microsoft.Azure.OpenAI.ItemResourceOutputMessage.coder.json(value)
                case .itemResourceFileSearchToolCall(let value): try Microsoft.Azure.OpenAI.ItemResourceFileSearchToolCall.coder.json(value)
                case .itemResourceComputerToolCall(let value): try Microsoft.Azure.OpenAI.ItemResourceComputerToolCall.coder.json(value)
                case .itemResourceComputerToolCallOutput(let value): try Microsoft.Azure.OpenAI.ItemResourceComputerToolCallOutput.coder.json(value)
                case .itemResourceWebSearchToolCall(let value): try Microsoft.Azure.OpenAI.ItemResourceWebSearchToolCall.coder.json(value)
                case .itemResourceFunctionToolCall(let value): try Microsoft.Azure.OpenAI.ItemResourceFunctionToolCall.coder.json(value)
                case .itemResourceFunctionToolCallOutput(let value): try Microsoft.Azure.OpenAI.ItemResourceFunctionToolCallOutput.coder.json(value)
                case .itemResourceToolSearchCall(let value): try Microsoft.Azure.OpenAI.ItemResourceToolSearchCall.coder.json(value)
                case .itemResourceToolSearchOutput(let value): try Microsoft.Azure.OpenAI.ItemResourceToolSearchOutput.coder.json(value)
                case .itemResourceReasoningItem(let value): try Microsoft.Azure.OpenAI.ItemResourceReasoningItem.coder.json(value)
                case .itemResourceCompactionBody(let value): try Microsoft.Azure.OpenAI.ItemResourceCompactionBody.coder.json(value)
                case .itemResourceImageGenToolCall(let value): try Microsoft.Azure.OpenAI.ItemResourceImageGenToolCall.coder.json(value)
                case .itemResourceCodeInterpreterToolCall(let value): try Microsoft.Azure.OpenAI.ItemResourceCodeInterpreterToolCall.coder.json(value)
                case .itemResourceLocalShellToolCall(let value): try Microsoft.Azure.OpenAI.ItemResourceLocalShellToolCall.coder.json(value)
                case .itemResourceLocalShellToolCallOutput(let value): try Microsoft.Azure.OpenAI.ItemResourceLocalShellToolCallOutput.coder.json(value)
                case .itemResourceFunctionShellCall(let value): try Microsoft.Azure.OpenAI.ItemResourceFunctionShellCall.coder.json(value)
                case .itemResourceFunctionShellCallOutput(let value): try Microsoft.Azure.OpenAI.ItemResourceFunctionShellCallOutput.coder.json(value)
                case .itemResourceApplyPatchToolCall(let value): try Microsoft.Azure.OpenAI.ItemResourceApplyPatchToolCall.coder.json(value)
                case .itemResourceApplyPatchToolCallOutput(let value): try Microsoft.Azure.OpenAI.ItemResourceApplyPatchToolCallOutput.coder.json(value)
                case .itemResourceMcpListTools(let value): try Microsoft.Azure.OpenAI.ItemResourceMcpListTools.coder.json(value)
                case .itemResourceMcpApprovalRequest(let value): try Microsoft.Azure.OpenAI.ItemResourceMcpApprovalRequest.coder.json(value)
                case .itemResourceMcpApprovalResponseResource(let value): try Microsoft.Azure.OpenAI.ItemResourceMcpApprovalResponseResource.coder.json(value)
                case .itemResourceMcpToolCall(let value): try Microsoft.Azure.OpenAI.ItemResourceMcpToolCall.coder.json(value)
                case .itemResourceCustomToolCallResource(let value): try Microsoft.Azure.OpenAI.ItemResourceCustomToolCallResource.coder.json(value)
                case .itemResourceCustomToolCallOutputResource(let value): try Microsoft.Azure.OpenAI.ItemResourceCustomToolCallOutputResource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
