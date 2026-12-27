public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum ToolChoiceParam: Hashable, Sendable, JSON.Coded {
        indirect case toolChoiceAllowed(Microsoft.Azure.OpenAI.ToolChoiceAllowed)
        indirect case toolChoiceMcp(Microsoft.Azure.OpenAI.ToolChoiceMCP)
        indirect case toolChoiceCustom(Microsoft.Azure.OpenAI.ToolChoiceCustom)
        indirect case specificApplyPatchParam(Microsoft.Azure.OpenAI.SpecificApplyPatchParam)
        indirect case specificFunctionShellParam(Microsoft.Azure.OpenAI.SpecificFunctionShellParam)
        indirect case toolChoiceFileSearch(Microsoft.Azure.OpenAI.ToolChoiceFileSearch)
        indirect case toolChoiceWebSearchPreview(Microsoft.Azure.OpenAI.ToolChoiceWebSearchPreview)
        indirect case toolChoiceComputerUsePreview(Microsoft.Azure.OpenAI.ToolChoiceComputerUsePreview)
        indirect case toolChoiceWebSearchPreview20250311(Microsoft.Azure.OpenAI.ToolChoiceWebSearchPreview20250311)
        indirect case toolChoiceImageGeneration(Microsoft.Azure.OpenAI.ToolChoiceImageGeneration)
        indirect case toolChoiceCodeInterpreter(Microsoft.Azure.OpenAI.ToolChoiceCodeInterpreter)
        indirect case toolChoiceComputer(Microsoft.Azure.OpenAI.ToolChoiceComputer)
        indirect case toolChoiceComputerUse(Microsoft.Azure.OpenAI.ToolChoiceComputerUse)
        indirect case toolChoiceFunction(Microsoft.Azure.OpenAI.ToolChoiceFunction)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.ToolChoiceParam {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("allowed_tools") { return .toolChoiceAllowed(try Microsoft.Azure.OpenAI.ToolChoiceAllowed.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp") { return .toolChoiceMcp(try Microsoft.Azure.OpenAI.ToolChoiceMCP.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom") { return .toolChoiceCustom(try Microsoft.Azure.OpenAI.ToolChoiceCustom.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function") { return .toolChoiceFunction(try Microsoft.Azure.OpenAI.ToolChoiceFunction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("apply_patch") { return .specificApplyPatchParam(try Microsoft.Azure.OpenAI.SpecificApplyPatchParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("shell") { return .specificFunctionShellParam(try Microsoft.Azure.OpenAI.SpecificFunctionShellParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_search") { return .toolChoiceFileSearch(try Microsoft.Azure.OpenAI.ToolChoiceFileSearch.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_search_preview") { return .toolChoiceWebSearchPreview(try Microsoft.Azure.OpenAI.ToolChoiceWebSearchPreview.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("computer_use_preview") {
                    return .toolChoiceComputerUsePreview(try Microsoft.Azure.OpenAI.ToolChoiceComputerUsePreview.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("web_search_preview_2025_03_11") {
                    return .toolChoiceWebSearchPreview20250311(try Microsoft.Azure.OpenAI.ToolChoiceWebSearchPreview20250311.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("image_generation") { return .toolChoiceImageGeneration(try Microsoft.Azure.OpenAI.ToolChoiceImageGeneration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code_interpreter") { return .toolChoiceCodeInterpreter(try Microsoft.Azure.OpenAI.ToolChoiceCodeInterpreter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("computer") { return .toolChoiceComputer(try Microsoft.Azure.OpenAI.ToolChoiceComputer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("computer_use") { return .toolChoiceComputerUse(try Microsoft.Azure.OpenAI.ToolChoiceComputerUse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .toolChoiceAllowed(let value): try Microsoft.Azure.OpenAI.ToolChoiceAllowed.coder.json(value)
                case .toolChoiceMcp(let value): try Microsoft.Azure.OpenAI.ToolChoiceMCP.coder.json(value)
                case .toolChoiceCustom(let value): try Microsoft.Azure.OpenAI.ToolChoiceCustom.coder.json(value)
                case .specificApplyPatchParam(let value): try Microsoft.Azure.OpenAI.SpecificApplyPatchParam.coder.json(value)
                case .specificFunctionShellParam(let value): try Microsoft.Azure.OpenAI.SpecificFunctionShellParam.coder.json(value)
                case .toolChoiceFileSearch(let value): try Microsoft.Azure.OpenAI.ToolChoiceFileSearch.coder.json(value)
                case .toolChoiceWebSearchPreview(let value): try Microsoft.Azure.OpenAI.ToolChoiceWebSearchPreview.coder.json(value)
                case .toolChoiceComputerUsePreview(let value): try Microsoft.Azure.OpenAI.ToolChoiceComputerUsePreview.coder.json(value)
                case .toolChoiceWebSearchPreview20250311(let value): try Microsoft.Azure.OpenAI.ToolChoiceWebSearchPreview20250311.coder.json(value)
                case .toolChoiceImageGeneration(let value): try Microsoft.Azure.OpenAI.ToolChoiceImageGeneration.coder.json(value)
                case .toolChoiceCodeInterpreter(let value): try Microsoft.Azure.OpenAI.ToolChoiceCodeInterpreter.coder.json(value)
                case .toolChoiceComputer(let value): try Microsoft.Azure.OpenAI.ToolChoiceComputer.coder.json(value)
                case .toolChoiceComputerUse(let value): try Microsoft.Azure.OpenAI.ToolChoiceComputerUse.coder.json(value)
                case .toolChoiceFunction(let value): try Microsoft.Azure.OpenAI.ToolChoiceFunction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
