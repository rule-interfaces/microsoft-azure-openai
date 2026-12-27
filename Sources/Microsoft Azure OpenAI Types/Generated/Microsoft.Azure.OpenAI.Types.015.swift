public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum InputItem: Hashable, Sendable, JSON.Coded {
        indirect case easyInputMessage(Microsoft.Azure.OpenAI.EasyInputMessage)
        indirect case itemReferenceParam(Microsoft.Azure.OpenAI.ItemReferenceParam)
        indirect case inputItemOutputMessage(Microsoft.Azure.OpenAI.InputItemOutputMessage)
        indirect case inputItemFileSearchToolCall(Microsoft.Azure.OpenAI.InputItemFileSearchToolCall)
        indirect case inputItemComputerToolCall(Microsoft.Azure.OpenAI.InputItemComputerToolCall)
        indirect case inputItemComputerCallOutputItemParam(Microsoft.Azure.OpenAI.InputItemComputerCallOutputItemParam)
        indirect case inputItemWebSearchToolCall(Microsoft.Azure.OpenAI.InputItemWebSearchToolCall)
        indirect case inputItemFunctionToolCall(Microsoft.Azure.OpenAI.InputItemFunctionToolCall)
        indirect case inputItemFunctionCallOutputItemParam(Microsoft.Azure.OpenAI.InputItemFunctionCallOutputItemParam)
        indirect case inputItemToolSearchCallItemParam(Microsoft.Azure.OpenAI.InputItemToolSearchCallItemParam)
        indirect case inputItemToolSearchOutputItemParam(Microsoft.Azure.OpenAI.InputItemToolSearchOutputItemParam)
        indirect case inputItemReasoningItem(Microsoft.Azure.OpenAI.InputItemReasoningItem)
        indirect case inputItemCompactionSummaryItemParam(Microsoft.Azure.OpenAI.InputItemCompactionSummaryItemParam)
        indirect case inputItemImageGenToolCall(Microsoft.Azure.OpenAI.InputItemImageGenToolCall)
        indirect case inputItemCodeInterpreterToolCall(Microsoft.Azure.OpenAI.InputItemCodeInterpreterToolCall)
        indirect case inputItemLocalShellToolCall(Microsoft.Azure.OpenAI.InputItemLocalShellToolCall)
        indirect case inputItemLocalShellToolCallOutput(Microsoft.Azure.OpenAI.InputItemLocalShellToolCallOutput)
        indirect case inputItemFunctionShellCallItemParam(Microsoft.Azure.OpenAI.InputItemFunctionShellCallItemParam)
        indirect case inputItemFunctionShellCallOutputItemParam(Microsoft.Azure.OpenAI.InputItemFunctionShellCallOutputItemParam)
        indirect case inputItemApplyPatchToolCallItemParam(Microsoft.Azure.OpenAI.InputItemApplyPatchToolCallItemParam)
        indirect case inputItemApplyPatchToolCallOutputItemParam(Microsoft.Azure.OpenAI.InputItemApplyPatchToolCallOutputItemParam)
        indirect case inputItemMcpListTools(Microsoft.Azure.OpenAI.InputItemMcpListTools)
        indirect case inputItemMcpApprovalRequest(Microsoft.Azure.OpenAI.InputItemMcpApprovalRequest)
        indirect case inputItemMcpApprovalResponse(Microsoft.Azure.OpenAI.InputItemMcpApprovalResponse)
        indirect case inputItemMcpToolCall(Microsoft.Azure.OpenAI.InputItemMcpToolCall)
        indirect case inputItemCustomToolCallOutput(Microsoft.Azure.OpenAI.InputItemCustomToolCallOutput)
        indirect case inputItemCustomToolCall(Microsoft.Azure.OpenAI.InputItemCustomToolCall)
        indirect case toolApprovalResponse(Microsoft.Azure.OpenAI.ToolApprovalResponse)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.InputItem {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("output_message") && json["role"] == .string("assistant") {
                    return .inputItemOutputMessage(try Microsoft.Azure.OpenAI.InputItemOutputMessage.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("computer_call") { return .inputItemComputerToolCall(try Microsoft.Azure.OpenAI.InputItemComputerToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function_call") { return .inputItemFunctionToolCall(try Microsoft.Azure.OpenAI.InputItemFunctionToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("local_shell_call") { return .inputItemLocalShellToolCall(try Microsoft.Azure.OpenAI.InputItemLocalShellToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_approval_request") {
                    return .inputItemMcpApprovalRequest(try Microsoft.Azure.OpenAI.InputItemMcpApprovalRequest.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("mcp_call") { return .inputItemMcpToolCall(try Microsoft.Azure.OpenAI.InputItemMcpToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_search_call") { return .inputItemFileSearchToolCall(try Microsoft.Azure.OpenAI.InputItemFileSearchToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_search_call") { return .inputItemWebSearchToolCall(try Microsoft.Azure.OpenAI.InputItemWebSearchToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code_interpreter_call") {
                    return .inputItemCodeInterpreterToolCall(try Microsoft.Azure.OpenAI.InputItemCodeInterpreterToolCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("apply_patch_call") {
                    return .inputItemApplyPatchToolCallItemParam(try Microsoft.Azure.OpenAI.InputItemApplyPatchToolCallItemParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("mcp_list_tools") { return .inputItemMcpListTools(try Microsoft.Azure.OpenAI.InputItemMcpListTools.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom_tool_call") { return .inputItemCustomToolCall(try Microsoft.Azure.OpenAI.InputItemCustomToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("message") { return .easyInputMessage(try Microsoft.Azure.OpenAI.EasyInputMessage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("computer_call_output") {
                    return .inputItemComputerCallOutputItemParam(try Microsoft.Azure.OpenAI.InputItemComputerCallOutputItemParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("function_call_output") {
                    return .inputItemFunctionCallOutputItemParam(try Microsoft.Azure.OpenAI.InputItemFunctionCallOutputItemParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("reasoning") { return .inputItemReasoningItem(try Microsoft.Azure.OpenAI.InputItemReasoningItem.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_generation_call") {
                    return .inputItemImageGenToolCall(try Microsoft.Azure.OpenAI.InputItemImageGenToolCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("local_shell_call_output") {
                    return .inputItemLocalShellToolCallOutput(try Microsoft.Azure.OpenAI.InputItemLocalShellToolCallOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("shell_call") {
                    return .inputItemFunctionShellCallItemParam(try Microsoft.Azure.OpenAI.InputItemFunctionShellCallItemParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("shell_call_output") {
                    return .inputItemFunctionShellCallOutputItemParam(try Microsoft.Azure.OpenAI.InputItemFunctionShellCallOutputItemParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("apply_patch_call_output") {
                    return .inputItemApplyPatchToolCallOutputItemParam(try Microsoft.Azure.OpenAI.InputItemApplyPatchToolCallOutputItemParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("mcp_approval_response") {
                    return .inputItemMcpApprovalResponse(try Microsoft.Azure.OpenAI.InputItemMcpApprovalResponse.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("custom_tool_call_output") {
                    return .inputItemCustomToolCallOutput(try Microsoft.Azure.OpenAI.InputItemCustomToolCallOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tool_approval_response") { return .toolApprovalResponse(try Microsoft.Azure.OpenAI.ToolApprovalResponse.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("item_reference") { return .itemReferenceParam(try Microsoft.Azure.OpenAI.ItemReferenceParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool_search_call") {
                    return .inputItemToolSearchCallItemParam(try Microsoft.Azure.OpenAI.InputItemToolSearchCallItemParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tool_search_output") {
                    return .inputItemToolSearchOutputItemParam(try Microsoft.Azure.OpenAI.InputItemToolSearchOutputItemParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("compaction") {
                    return .inputItemCompactionSummaryItemParam(try Microsoft.Azure.OpenAI.InputItemCompactionSummaryItemParam.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .easyInputMessage(let value): try Microsoft.Azure.OpenAI.EasyInputMessage.coder.json(value)
                case .itemReferenceParam(let value): try Microsoft.Azure.OpenAI.ItemReferenceParam.coder.json(value)
                case .inputItemOutputMessage(let value): try Microsoft.Azure.OpenAI.InputItemOutputMessage.coder.json(value)
                case .inputItemFileSearchToolCall(let value): try Microsoft.Azure.OpenAI.InputItemFileSearchToolCall.coder.json(value)
                case .inputItemComputerToolCall(let value): try Microsoft.Azure.OpenAI.InputItemComputerToolCall.coder.json(value)
                case .inputItemComputerCallOutputItemParam(let value): try Microsoft.Azure.OpenAI.InputItemComputerCallOutputItemParam.coder.json(value)
                case .inputItemWebSearchToolCall(let value): try Microsoft.Azure.OpenAI.InputItemWebSearchToolCall.coder.json(value)
                case .inputItemFunctionToolCall(let value): try Microsoft.Azure.OpenAI.InputItemFunctionToolCall.coder.json(value)
                case .inputItemFunctionCallOutputItemParam(let value): try Microsoft.Azure.OpenAI.InputItemFunctionCallOutputItemParam.coder.json(value)
                case .inputItemToolSearchCallItemParam(let value): try Microsoft.Azure.OpenAI.InputItemToolSearchCallItemParam.coder.json(value)
                case .inputItemToolSearchOutputItemParam(let value): try Microsoft.Azure.OpenAI.InputItemToolSearchOutputItemParam.coder.json(value)
                case .inputItemReasoningItem(let value): try Microsoft.Azure.OpenAI.InputItemReasoningItem.coder.json(value)
                case .inputItemCompactionSummaryItemParam(let value): try Microsoft.Azure.OpenAI.InputItemCompactionSummaryItemParam.coder.json(value)
                case .inputItemImageGenToolCall(let value): try Microsoft.Azure.OpenAI.InputItemImageGenToolCall.coder.json(value)
                case .inputItemCodeInterpreterToolCall(let value): try Microsoft.Azure.OpenAI.InputItemCodeInterpreterToolCall.coder.json(value)
                case .inputItemLocalShellToolCall(let value): try Microsoft.Azure.OpenAI.InputItemLocalShellToolCall.coder.json(value)
                case .inputItemLocalShellToolCallOutput(let value): try Microsoft.Azure.OpenAI.InputItemLocalShellToolCallOutput.coder.json(value)
                case .inputItemFunctionShellCallItemParam(let value): try Microsoft.Azure.OpenAI.InputItemFunctionShellCallItemParam.coder.json(value)
                case .inputItemFunctionShellCallOutputItemParam(let value): try Microsoft.Azure.OpenAI.InputItemFunctionShellCallOutputItemParam.coder.json(value)
                case .inputItemApplyPatchToolCallItemParam(let value): try Microsoft.Azure.OpenAI.InputItemApplyPatchToolCallItemParam.coder.json(value)
                case .inputItemApplyPatchToolCallOutputItemParam(let value): try Microsoft.Azure.OpenAI.InputItemApplyPatchToolCallOutputItemParam.coder.json(value)
                case .inputItemMcpListTools(let value): try Microsoft.Azure.OpenAI.InputItemMcpListTools.coder.json(value)
                case .inputItemMcpApprovalRequest(let value): try Microsoft.Azure.OpenAI.InputItemMcpApprovalRequest.coder.json(value)
                case .inputItemMcpApprovalResponse(let value): try Microsoft.Azure.OpenAI.InputItemMcpApprovalResponse.coder.json(value)
                case .inputItemMcpToolCall(let value): try Microsoft.Azure.OpenAI.InputItemMcpToolCall.coder.json(value)
                case .inputItemCustomToolCallOutput(let value): try Microsoft.Azure.OpenAI.InputItemCustomToolCallOutput.coder.json(value)
                case .inputItemCustomToolCall(let value): try Microsoft.Azure.OpenAI.InputItemCustomToolCall.coder.json(value)
                case .toolApprovalResponse(let value): try Microsoft.Azure.OpenAI.ToolApprovalResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
