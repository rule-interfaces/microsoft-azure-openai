public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum OutputItem: Hashable, Sendable, JSON.Coded {
        indirect case outputItemOutputMessage(Microsoft.Azure.OpenAI.OutputItemOutputMessage)
        indirect case outputItemFileSearchToolCall(Microsoft.Azure.OpenAI.OutputItemFileSearchToolCall)
        indirect case outputItemFunctionToolCall(Microsoft.Azure.OpenAI.OutputItemFunctionToolCall)
        indirect case outputItemFunctionToolCallOutput(Microsoft.Azure.OpenAI.OutputItemFunctionToolCallOutput)
        indirect case outputItemWebSearchToolCall(Microsoft.Azure.OpenAI.OutputItemWebSearchToolCall)
        indirect case outputItemComputerToolCall(Microsoft.Azure.OpenAI.OutputItemComputerToolCall)
        indirect case outputItemComputerToolCallOutput(Microsoft.Azure.OpenAI.OutputItemComputerToolCallOutput)
        indirect case outputItemReasoningItem(Microsoft.Azure.OpenAI.OutputItemReasoningItem)
        indirect case outputItemToolSearchCall(Microsoft.Azure.OpenAI.OutputItemToolSearchCall)
        indirect case outputItemToolSearchOutput(Microsoft.Azure.OpenAI.OutputItemToolSearchOutput)
        indirect case outputItemCompactionBody(Microsoft.Azure.OpenAI.OutputItemCompactionBody)
        indirect case outputItemImageGenToolCall(Microsoft.Azure.OpenAI.OutputItemImageGenToolCall)
        indirect case outputItemCodeInterpreterToolCall(Microsoft.Azure.OpenAI.OutputItemCodeInterpreterToolCall)
        indirect case outputItemLocalShellToolCall(Microsoft.Azure.OpenAI.OutputItemLocalShellToolCall)
        indirect case outputItemLocalShellToolCallOutput(Microsoft.Azure.OpenAI.OutputItemLocalShellToolCallOutput)
        indirect case outputItemFunctionShellCall(Microsoft.Azure.OpenAI.OutputItemFunctionShellCall)
        indirect case outputItemFunctionShellCallOutput(Microsoft.Azure.OpenAI.OutputItemFunctionShellCallOutput)
        indirect case outputItemApplyPatchToolCall(Microsoft.Azure.OpenAI.OutputItemApplyPatchToolCall)
        indirect case outputItemApplyPatchToolCallOutput(Microsoft.Azure.OpenAI.OutputItemApplyPatchToolCallOutput)
        indirect case outputItemMcpToolCall(Microsoft.Azure.OpenAI.OutputItemMcpToolCall)
        indirect case outputItemMcpListTools(Microsoft.Azure.OpenAI.OutputItemMcpListTools)
        indirect case outputItemMcpApprovalRequest(Microsoft.Azure.OpenAI.OutputItemMcpApprovalRequest)
        indirect case outputItemMcpApprovalResponseResource(Microsoft.Azure.OpenAI.OutputItemMcpApprovalResponseResource)
        indirect case outputItemCustomToolCallResource(Microsoft.Azure.OpenAI.OutputItemCustomToolCallResource)
        indirect case outputItemCustomToolCallOutputResource(Microsoft.Azure.OpenAI.OutputItemCustomToolCallOutputResource)
        indirect case toolApprovalRequest(Microsoft.Azure.OpenAI.ToolApprovalRequest)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.OutputItem {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("output_message") && json["role"] == .string("assistant") {
                    return .outputItemOutputMessage(try Microsoft.Azure.OpenAI.OutputItemOutputMessage.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tool_approval_request") { return .toolApprovalRequest(try Microsoft.Azure.OpenAI.ToolApprovalRequest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function_call") { return .outputItemFunctionToolCall(try Microsoft.Azure.OpenAI.OutputItemFunctionToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("computer_call") { return .outputItemComputerToolCall(try Microsoft.Azure.OpenAI.OutputItemComputerToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool_search_call") { return .outputItemToolSearchCall(try Microsoft.Azure.OpenAI.OutputItemToolSearchCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool_search_output") { return .outputItemToolSearchOutput(try Microsoft.Azure.OpenAI.OutputItemToolSearchOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("local_shell_call") {
                    return .outputItemLocalShellToolCall(try Microsoft.Azure.OpenAI.OutputItemLocalShellToolCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("shell_call") { return .outputItemFunctionShellCall(try Microsoft.Azure.OpenAI.OutputItemFunctionShellCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("shell_call_output") {
                    return .outputItemFunctionShellCallOutput(try Microsoft.Azure.OpenAI.OutputItemFunctionShellCallOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("apply_patch_call") {
                    return .outputItemApplyPatchToolCall(try Microsoft.Azure.OpenAI.OutputItemApplyPatchToolCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("mcp_call") { return .outputItemMcpToolCall(try Microsoft.Azure.OpenAI.OutputItemMcpToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_approval_request") {
                    return .outputItemMcpApprovalRequest(try Microsoft.Azure.OpenAI.OutputItemMcpApprovalRequest.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("custom_tool_call") {
                    return .outputItemCustomToolCallResource(try Microsoft.Azure.OpenAI.OutputItemCustomToolCallResource.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("file_search_call") {
                    return .outputItemFileSearchToolCall(try Microsoft.Azure.OpenAI.OutputItemFileSearchToolCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("function_call_output") {
                    return .outputItemFunctionToolCallOutput(try Microsoft.Azure.OpenAI.OutputItemFunctionToolCallOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("web_search_call") { return .outputItemWebSearchToolCall(try Microsoft.Azure.OpenAI.OutputItemWebSearchToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("computer_call_output") {
                    return .outputItemComputerToolCallOutput(try Microsoft.Azure.OpenAI.OutputItemComputerToolCallOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("code_interpreter_call") {
                    return .outputItemCodeInterpreterToolCall(try Microsoft.Azure.OpenAI.OutputItemCodeInterpreterToolCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("apply_patch_call_output") {
                    return .outputItemApplyPatchToolCallOutput(try Microsoft.Azure.OpenAI.OutputItemApplyPatchToolCallOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("mcp_list_tools") { return .outputItemMcpListTools(try Microsoft.Azure.OpenAI.OutputItemMcpListTools.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_approval_response") {
                    return .outputItemMcpApprovalResponseResource(try Microsoft.Azure.OpenAI.OutputItemMcpApprovalResponseResource.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("custom_tool_call_output") {
                    return .outputItemCustomToolCallOutputResource(try Microsoft.Azure.OpenAI.OutputItemCustomToolCallOutputResource.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("reasoning") { return .outputItemReasoningItem(try Microsoft.Azure.OpenAI.OutputItemReasoningItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("compaction") { return .outputItemCompactionBody(try Microsoft.Azure.OpenAI.OutputItemCompactionBody.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_generation_call") {
                    return .outputItemImageGenToolCall(try Microsoft.Azure.OpenAI.OutputItemImageGenToolCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("local_shell_call_output") {
                    return .outputItemLocalShellToolCallOutput(try Microsoft.Azure.OpenAI.OutputItemLocalShellToolCallOutput.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .outputItemOutputMessage(let value): try Microsoft.Azure.OpenAI.OutputItemOutputMessage.coder.json(value)
                case .outputItemFileSearchToolCall(let value): try Microsoft.Azure.OpenAI.OutputItemFileSearchToolCall.coder.json(value)
                case .outputItemFunctionToolCall(let value): try Microsoft.Azure.OpenAI.OutputItemFunctionToolCall.coder.json(value)
                case .outputItemFunctionToolCallOutput(let value): try Microsoft.Azure.OpenAI.OutputItemFunctionToolCallOutput.coder.json(value)
                case .outputItemWebSearchToolCall(let value): try Microsoft.Azure.OpenAI.OutputItemWebSearchToolCall.coder.json(value)
                case .outputItemComputerToolCall(let value): try Microsoft.Azure.OpenAI.OutputItemComputerToolCall.coder.json(value)
                case .outputItemComputerToolCallOutput(let value): try Microsoft.Azure.OpenAI.OutputItemComputerToolCallOutput.coder.json(value)
                case .outputItemReasoningItem(let value): try Microsoft.Azure.OpenAI.OutputItemReasoningItem.coder.json(value)
                case .outputItemToolSearchCall(let value): try Microsoft.Azure.OpenAI.OutputItemToolSearchCall.coder.json(value)
                case .outputItemToolSearchOutput(let value): try Microsoft.Azure.OpenAI.OutputItemToolSearchOutput.coder.json(value)
                case .outputItemCompactionBody(let value): try Microsoft.Azure.OpenAI.OutputItemCompactionBody.coder.json(value)
                case .outputItemImageGenToolCall(let value): try Microsoft.Azure.OpenAI.OutputItemImageGenToolCall.coder.json(value)
                case .outputItemCodeInterpreterToolCall(let value): try Microsoft.Azure.OpenAI.OutputItemCodeInterpreterToolCall.coder.json(value)
                case .outputItemLocalShellToolCall(let value): try Microsoft.Azure.OpenAI.OutputItemLocalShellToolCall.coder.json(value)
                case .outputItemLocalShellToolCallOutput(let value): try Microsoft.Azure.OpenAI.OutputItemLocalShellToolCallOutput.coder.json(value)
                case .outputItemFunctionShellCall(let value): try Microsoft.Azure.OpenAI.OutputItemFunctionShellCall.coder.json(value)
                case .outputItemFunctionShellCallOutput(let value): try Microsoft.Azure.OpenAI.OutputItemFunctionShellCallOutput.coder.json(value)
                case .outputItemApplyPatchToolCall(let value): try Microsoft.Azure.OpenAI.OutputItemApplyPatchToolCall.coder.json(value)
                case .outputItemApplyPatchToolCallOutput(let value): try Microsoft.Azure.OpenAI.OutputItemApplyPatchToolCallOutput.coder.json(value)
                case .outputItemMcpToolCall(let value): try Microsoft.Azure.OpenAI.OutputItemMcpToolCall.coder.json(value)
                case .outputItemMcpListTools(let value): try Microsoft.Azure.OpenAI.OutputItemMcpListTools.coder.json(value)
                case .outputItemMcpApprovalRequest(let value): try Microsoft.Azure.OpenAI.OutputItemMcpApprovalRequest.coder.json(value)
                case .outputItemMcpApprovalResponseResource(let value): try Microsoft.Azure.OpenAI.OutputItemMcpApprovalResponseResource.coder.json(value)
                case .outputItemCustomToolCallResource(let value): try Microsoft.Azure.OpenAI.OutputItemCustomToolCallResource.coder.json(value)
                case .outputItemCustomToolCallOutputResource(let value): try Microsoft.Azure.OpenAI.OutputItemCustomToolCallOutputResource.coder.json(value)
                case .toolApprovalRequest(let value): try Microsoft.Azure.OpenAI.ToolApprovalRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
