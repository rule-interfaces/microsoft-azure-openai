public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum ConversationItem: Hashable, Sendable, JSON.Coded {
        indirect case conversationItemMessage(Microsoft.Azure.OpenAI.ConversationItemMessage)
        indirect case conversationItemFunctionToolCall(Microsoft.Azure.OpenAI.ConversationItemFunctionToolCall)
        indirect case conversationItemFunctionToolCallOutput(Microsoft.Azure.OpenAI.ConversationItemFunctionToolCallOutput)
        indirect case conversationItemFileSearchToolCall(Microsoft.Azure.OpenAI.ConversationItemFileSearchToolCall)
        indirect case conversationItemWebSearchToolCall(Microsoft.Azure.OpenAI.ConversationItemWebSearchToolCall)
        indirect case conversationItemImageGenToolCall(Microsoft.Azure.OpenAI.ConversationItemImageGenToolCall)
        indirect case conversationItemComputerToolCall(Microsoft.Azure.OpenAI.ConversationItemComputerToolCall)
        indirect case conversationItemComputerToolCallOutput(Microsoft.Azure.OpenAI.ConversationItemComputerToolCallOutput)
        indirect case conversationItemToolSearchCall(Microsoft.Azure.OpenAI.ConversationItemToolSearchCall)
        indirect case conversationItemToolSearchOutput(Microsoft.Azure.OpenAI.ConversationItemToolSearchOutput)
        indirect case conversationItemReasoningItem(Microsoft.Azure.OpenAI.ConversationItemReasoningItem)
        indirect case conversationItemCompactionBody(Microsoft.Azure.OpenAI.ConversationItemCompactionBody)
        indirect case conversationItemCodeInterpreterToolCall(Microsoft.Azure.OpenAI.ConversationItemCodeInterpreterToolCall)
        indirect case conversationItemLocalShellToolCall(Microsoft.Azure.OpenAI.ConversationItemLocalShellToolCall)
        indirect case conversationItemLocalShellToolCallOutput(Microsoft.Azure.OpenAI.ConversationItemLocalShellToolCallOutput)
        indirect case conversationItemFunctionShellCall(Microsoft.Azure.OpenAI.ConversationItemFunctionShellCall)
        indirect case conversationItemFunctionShellCallOutput(Microsoft.Azure.OpenAI.ConversationItemFunctionShellCallOutput)
        indirect case conversationItemApplyPatchToolCall(Microsoft.Azure.OpenAI.ConversationItemApplyPatchToolCall)
        indirect case conversationItemApplyPatchToolCallOutput(Microsoft.Azure.OpenAI.ConversationItemApplyPatchToolCallOutput)
        indirect case conversationItemMcpListTools(Microsoft.Azure.OpenAI.ConversationItemMcpListTools)
        indirect case conversationItemMcpApprovalRequest(Microsoft.Azure.OpenAI.ConversationItemMcpApprovalRequest)
        indirect case conversationItemMcpApprovalResponseResource(Microsoft.Azure.OpenAI.ConversationItemMcpApprovalResponseResource)
        indirect case conversationItemMcpToolCall(Microsoft.Azure.OpenAI.ConversationItemMcpToolCall)
        indirect case conversationItemCustomToolCallResource(Microsoft.Azure.OpenAI.ConversationItemCustomToolCallResource)
        indirect case conversationItemCustomToolCallOutputResource(Microsoft.Azure.OpenAI.ConversationItemCustomToolCallOutputResource)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.ConversationItem {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("message") { return .conversationItemMessage(try Microsoft.Azure.OpenAI.ConversationItemMessage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function_call") {
                    return .conversationItemFunctionToolCall(try Microsoft.Azure.OpenAI.ConversationItemFunctionToolCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("computer_call") {
                    return .conversationItemComputerToolCall(try Microsoft.Azure.OpenAI.ConversationItemComputerToolCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tool_search_call") {
                    return .conversationItemToolSearchCall(try Microsoft.Azure.OpenAI.ConversationItemToolSearchCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tool_search_output") {
                    return .conversationItemToolSearchOutput(try Microsoft.Azure.OpenAI.ConversationItemToolSearchOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("local_shell_call") {
                    return .conversationItemLocalShellToolCall(try Microsoft.Azure.OpenAI.ConversationItemLocalShellToolCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("shell_call") {
                    return .conversationItemFunctionShellCall(try Microsoft.Azure.OpenAI.ConversationItemFunctionShellCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("shell_call_output") {
                    return .conversationItemFunctionShellCallOutput(try Microsoft.Azure.OpenAI.ConversationItemFunctionShellCallOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("apply_patch_call") {
                    return .conversationItemApplyPatchToolCall(try Microsoft.Azure.OpenAI.ConversationItemApplyPatchToolCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("mcp_approval_request") {
                    return .conversationItemMcpApprovalRequest(try Microsoft.Azure.OpenAI.ConversationItemMcpApprovalRequest.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("mcp_call") { return .conversationItemMcpToolCall(try Microsoft.Azure.OpenAI.ConversationItemMcpToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom_tool_call") {
                    return .conversationItemCustomToolCallResource(try Microsoft.Azure.OpenAI.ConversationItemCustomToolCallResource.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("function_call_output") {
                    return .conversationItemFunctionToolCallOutput(try Microsoft.Azure.OpenAI.ConversationItemFunctionToolCallOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("file_search_call") {
                    return .conversationItemFileSearchToolCall(try Microsoft.Azure.OpenAI.ConversationItemFileSearchToolCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("web_search_call") {
                    return .conversationItemWebSearchToolCall(try Microsoft.Azure.OpenAI.ConversationItemWebSearchToolCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("computer_call_output") {
                    return .conversationItemComputerToolCallOutput(try Microsoft.Azure.OpenAI.ConversationItemComputerToolCallOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("code_interpreter_call") {
                    return .conversationItemCodeInterpreterToolCall(try Microsoft.Azure.OpenAI.ConversationItemCodeInterpreterToolCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("apply_patch_call_output") {
                    return .conversationItemApplyPatchToolCallOutput(try Microsoft.Azure.OpenAI.ConversationItemApplyPatchToolCallOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("mcp_list_tools") { return .conversationItemMcpListTools(try Microsoft.Azure.OpenAI.ConversationItemMcpListTools.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_approval_response") {
                    return .conversationItemMcpApprovalResponseResource(try Microsoft.Azure.OpenAI.ConversationItemMcpApprovalResponseResource.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("custom_tool_call_output") {
                    return .conversationItemCustomToolCallOutputResource(try Microsoft.Azure.OpenAI.ConversationItemCustomToolCallOutputResource.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("image_generation_call") {
                    return .conversationItemImageGenToolCall(try Microsoft.Azure.OpenAI.ConversationItemImageGenToolCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("reasoning") { return .conversationItemReasoningItem(try Microsoft.Azure.OpenAI.ConversationItemReasoningItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("compaction") { return .conversationItemCompactionBody(try Microsoft.Azure.OpenAI.ConversationItemCompactionBody.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("local_shell_call_output") {
                    return .conversationItemLocalShellToolCallOutput(try Microsoft.Azure.OpenAI.ConversationItemLocalShellToolCallOutput.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .conversationItemMessage(let value): try Microsoft.Azure.OpenAI.ConversationItemMessage.coder.json(value)
                case .conversationItemFunctionToolCall(let value): try Microsoft.Azure.OpenAI.ConversationItemFunctionToolCall.coder.json(value)
                case .conversationItemFunctionToolCallOutput(let value): try Microsoft.Azure.OpenAI.ConversationItemFunctionToolCallOutput.coder.json(value)
                case .conversationItemFileSearchToolCall(let value): try Microsoft.Azure.OpenAI.ConversationItemFileSearchToolCall.coder.json(value)
                case .conversationItemWebSearchToolCall(let value): try Microsoft.Azure.OpenAI.ConversationItemWebSearchToolCall.coder.json(value)
                case .conversationItemImageGenToolCall(let value): try Microsoft.Azure.OpenAI.ConversationItemImageGenToolCall.coder.json(value)
                case .conversationItemComputerToolCall(let value): try Microsoft.Azure.OpenAI.ConversationItemComputerToolCall.coder.json(value)
                case .conversationItemComputerToolCallOutput(let value): try Microsoft.Azure.OpenAI.ConversationItemComputerToolCallOutput.coder.json(value)
                case .conversationItemToolSearchCall(let value): try Microsoft.Azure.OpenAI.ConversationItemToolSearchCall.coder.json(value)
                case .conversationItemToolSearchOutput(let value): try Microsoft.Azure.OpenAI.ConversationItemToolSearchOutput.coder.json(value)
                case .conversationItemReasoningItem(let value): try Microsoft.Azure.OpenAI.ConversationItemReasoningItem.coder.json(value)
                case .conversationItemCompactionBody(let value): try Microsoft.Azure.OpenAI.ConversationItemCompactionBody.coder.json(value)
                case .conversationItemCodeInterpreterToolCall(let value): try Microsoft.Azure.OpenAI.ConversationItemCodeInterpreterToolCall.coder.json(value)
                case .conversationItemLocalShellToolCall(let value): try Microsoft.Azure.OpenAI.ConversationItemLocalShellToolCall.coder.json(value)
                case .conversationItemLocalShellToolCallOutput(let value): try Microsoft.Azure.OpenAI.ConversationItemLocalShellToolCallOutput.coder.json(value)
                case .conversationItemFunctionShellCall(let value): try Microsoft.Azure.OpenAI.ConversationItemFunctionShellCall.coder.json(value)
                case .conversationItemFunctionShellCallOutput(let value): try Microsoft.Azure.OpenAI.ConversationItemFunctionShellCallOutput.coder.json(value)
                case .conversationItemApplyPatchToolCall(let value): try Microsoft.Azure.OpenAI.ConversationItemApplyPatchToolCall.coder.json(value)
                case .conversationItemApplyPatchToolCallOutput(let value): try Microsoft.Azure.OpenAI.ConversationItemApplyPatchToolCallOutput.coder.json(value)
                case .conversationItemMcpListTools(let value): try Microsoft.Azure.OpenAI.ConversationItemMcpListTools.coder.json(value)
                case .conversationItemMcpApprovalRequest(let value): try Microsoft.Azure.OpenAI.ConversationItemMcpApprovalRequest.coder.json(value)
                case .conversationItemMcpApprovalResponseResource(let value): try Microsoft.Azure.OpenAI.ConversationItemMcpApprovalResponseResource.coder.json(value)
                case .conversationItemMcpToolCall(let value): try Microsoft.Azure.OpenAI.ConversationItemMcpToolCall.coder.json(value)
                case .conversationItemCustomToolCallResource(let value): try Microsoft.Azure.OpenAI.ConversationItemCustomToolCallResource.coder.json(value)
                case .conversationItemCustomToolCallOutputResource(let value): try Microsoft.Azure.OpenAI.ConversationItemCustomToolCallOutputResource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
