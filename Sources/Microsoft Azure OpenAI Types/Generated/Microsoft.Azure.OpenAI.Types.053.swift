public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum ResponseStreamEvent: Hashable, Sendable, JSON.Coded {
        indirect case responseAudioDoneEvent(Microsoft.Azure.OpenAI.ResponseAudioDoneEvent)
        indirect case responseAudioTranscriptDeltaEvent(Microsoft.Azure.OpenAI.ResponseAudioTranscriptDeltaEvent)
        indirect case responseAudioTranscriptDoneEvent(Microsoft.Azure.OpenAI.ResponseAudioTranscriptDoneEvent)
        indirect case responseCodeInterpreterCallCodeDeltaEvent(Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallCodeDeltaEvent)
        indirect case responseCodeInterpreterCallCodeDoneEvent(Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallCodeDoneEvent)
        indirect case responseCodeInterpreterCallCompletedEvent(Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallCompletedEvent)
        indirect case responseCodeInterpreterCallInProgressEvent(Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallInProgressEvent)
        indirect case responseCodeInterpreterCallInterpretingEvent(Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallInterpretingEvent)
        indirect case responseCompletedEvent(Microsoft.Azure.OpenAI.ResponseCompletedEvent)
        indirect case responseContentPartAddedEvent(Microsoft.Azure.OpenAI.ResponseContentPartAddedEvent)
        indirect case responseContentPartDoneEvent(Microsoft.Azure.OpenAI.ResponseContentPartDoneEvent)
        indirect case responseCreatedEvent(Microsoft.Azure.OpenAI.ResponseCreatedEvent)
        indirect case responseCustomToolCallInputDeltaEvent(Microsoft.Azure.OpenAI.ResponseCustomToolCallInputDeltaEvent)
        indirect case responseCustomToolCallInputDoneEvent(Microsoft.Azure.OpenAI.ResponseCustomToolCallInputDoneEvent)
        indirect case responseErrorEvent(Microsoft.Azure.OpenAI.ResponseErrorEvent)
        indirect case responseFailedEvent(Microsoft.Azure.OpenAI.ResponseFailedEvent)
        indirect case responseFileSearchCallCompletedEvent(Microsoft.Azure.OpenAI.ResponseFileSearchCallCompletedEvent)
        indirect case responseFileSearchCallInProgressEvent(Microsoft.Azure.OpenAI.ResponseFileSearchCallInProgressEvent)
        indirect case responseFileSearchCallSearchingEvent(Microsoft.Azure.OpenAI.ResponseFileSearchCallSearchingEvent)
        indirect case responseFunctionCallArgumentsDeltaEvent(Microsoft.Azure.OpenAI.ResponseFunctionCallArgumentsDeltaEvent)
        indirect case responseFunctionCallArgumentsDoneEvent(Microsoft.Azure.OpenAI.ResponseFunctionCallArgumentsDoneEvent)
        indirect case responseImageGenCallCompletedEvent(Microsoft.Azure.OpenAI.ResponseImageGenCallCompletedEvent)
        indirect case responseImageGenCallGeneratingEvent(Microsoft.Azure.OpenAI.ResponseImageGenCallGeneratingEvent)
        indirect case responseImageGenCallInProgressEvent(Microsoft.Azure.OpenAI.ResponseImageGenCallInProgressEvent)
        indirect case responseImageGenCallPartialImageEvent(Microsoft.Azure.OpenAI.ResponseImageGenCallPartialImageEvent)
        indirect case responseInProgressEvent(Microsoft.Azure.OpenAI.ResponseInProgressEvent)
        indirect case responseIncompleteEvent(Microsoft.Azure.OpenAI.ResponseIncompleteEvent)
        indirect case responseMcpCallArgumentsDeltaEvent(Microsoft.Azure.OpenAI.ResponseMCPCallArgumentsDeltaEvent)
        indirect case responseMcpCallArgumentsDoneEvent(Microsoft.Azure.OpenAI.ResponseMCPCallArgumentsDoneEvent)
        indirect case responseMcpCallCompletedEvent(Microsoft.Azure.OpenAI.ResponseMCPCallCompletedEvent)
        indirect case responseMcpCallFailedEvent(Microsoft.Azure.OpenAI.ResponseMCPCallFailedEvent)
        indirect case responseMcpCallInProgressEvent(Microsoft.Azure.OpenAI.ResponseMCPCallInProgressEvent)
        indirect case responseMcpListToolsCompletedEvent(Microsoft.Azure.OpenAI.ResponseMCPListToolsCompletedEvent)
        indirect case responseMcpListToolsFailedEvent(Microsoft.Azure.OpenAI.ResponseMCPListToolsFailedEvent)
        indirect case responseMcpListToolsInProgressEvent(Microsoft.Azure.OpenAI.ResponseMCPListToolsInProgressEvent)
        indirect case responseOutputItemAddedEvent(Microsoft.Azure.OpenAI.ResponseOutputItemAddedEvent)
        indirect case responseOutputItemDoneEvent(Microsoft.Azure.OpenAI.ResponseOutputItemDoneEvent)
        indirect case responseOutputTextAnnotationAddedEvent(Microsoft.Azure.OpenAI.ResponseOutputTextAnnotationAddedEvent)
        indirect case responseQueuedEvent(Microsoft.Azure.OpenAI.ResponseQueuedEvent)
        indirect case responseReasoningSummaryPartAddedEvent(Microsoft.Azure.OpenAI.ResponseReasoningSummaryPartAddedEvent)
        indirect case responseReasoningSummaryPartDoneEvent(Microsoft.Azure.OpenAI.ResponseReasoningSummaryPartDoneEvent)
        indirect case responseReasoningSummaryTextDeltaEvent(Microsoft.Azure.OpenAI.ResponseReasoningSummaryTextDeltaEvent)
        indirect case responseReasoningSummaryTextDoneEvent(Microsoft.Azure.OpenAI.ResponseReasoningSummaryTextDoneEvent)
        indirect case responseReasoningTextDeltaEvent(Microsoft.Azure.OpenAI.ResponseReasoningTextDeltaEvent)
        indirect case responseReasoningTextDoneEvent(Microsoft.Azure.OpenAI.ResponseReasoningTextDoneEvent)
        indirect case responseRefusalDeltaEvent(Microsoft.Azure.OpenAI.ResponseRefusalDeltaEvent)
        indirect case responseRefusalDoneEvent(Microsoft.Azure.OpenAI.ResponseRefusalDoneEvent)
        indirect case responseTextDeltaEvent(Microsoft.Azure.OpenAI.ResponseTextDeltaEvent)
        indirect case responseTextDoneEvent(Microsoft.Azure.OpenAI.ResponseTextDoneEvent)
        indirect case responseWebSearchCallCompletedEvent(Microsoft.Azure.OpenAI.ResponseWebSearchCallCompletedEvent)
        indirect case responseWebSearchCallInProgressEvent(Microsoft.Azure.OpenAI.ResponseWebSearchCallInProgressEvent)
        indirect case responseWebSearchCallSearchingEvent(Microsoft.Azure.OpenAI.ResponseWebSearchCallSearchingEvent)
        indirect case responseAudioDeltaEvent(Microsoft.Azure.OpenAI.ResponseAudioDeltaEvent)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.ResponseStreamEvent {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("response.output_text.annotation.added") {
                    return .responseOutputTextAnnotationAddedEvent(try Microsoft.Azure.OpenAI.ResponseOutputTextAnnotationAddedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.output_text.delta") { return .responseTextDeltaEvent(try Microsoft.Azure.OpenAI.ResponseTextDeltaEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.output_text.done") { return .responseTextDoneEvent(try Microsoft.Azure.OpenAI.ResponseTextDoneEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.content_part.added") {
                    return .responseContentPartAddedEvent(try Microsoft.Azure.OpenAI.ResponseContentPartAddedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.content_part.done") {
                    return .responseContentPartDoneEvent(try Microsoft.Azure.OpenAI.ResponseContentPartDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.function_call_arguments.done") {
                    return .responseFunctionCallArgumentsDoneEvent(try Microsoft.Azure.OpenAI.ResponseFunctionCallArgumentsDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.image_generation_call.partial_image") {
                    return .responseImageGenCallPartialImageEvent(try Microsoft.Azure.OpenAI.ResponseImageGenCallPartialImageEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.reasoning_summary_part.added") {
                    return .responseReasoningSummaryPartAddedEvent(try Microsoft.Azure.OpenAI.ResponseReasoningSummaryPartAddedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.reasoning_summary_part.done") {
                    return .responseReasoningSummaryPartDoneEvent(try Microsoft.Azure.OpenAI.ResponseReasoningSummaryPartDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.reasoning_summary_text.delta") {
                    return .responseReasoningSummaryTextDeltaEvent(try Microsoft.Azure.OpenAI.ResponseReasoningSummaryTextDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.reasoning_summary_text.done") {
                    return .responseReasoningSummaryTextDoneEvent(try Microsoft.Azure.OpenAI.ResponseReasoningSummaryTextDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.reasoning_text.delta") {
                    return .responseReasoningTextDeltaEvent(try Microsoft.Azure.OpenAI.ResponseReasoningTextDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.reasoning_text.done") {
                    return .responseReasoningTextDoneEvent(try Microsoft.Azure.OpenAI.ResponseReasoningTextDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.refusal.delta") {
                    return .responseRefusalDeltaEvent(try Microsoft.Azure.OpenAI.ResponseRefusalDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.refusal.done") { return .responseRefusalDoneEvent(try Microsoft.Azure.OpenAI.ResponseRefusalDoneEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.code_interpreter_call_code.delta") {
                    return .responseCodeInterpreterCallCodeDeltaEvent(try Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallCodeDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.code_interpreter_call_code.done") {
                    return .responseCodeInterpreterCallCodeDoneEvent(try Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallCodeDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.custom_tool_call_input.delta") {
                    return .responseCustomToolCallInputDeltaEvent(try Microsoft.Azure.OpenAI.ResponseCustomToolCallInputDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.custom_tool_call_input.done") {
                    return .responseCustomToolCallInputDoneEvent(try Microsoft.Azure.OpenAI.ResponseCustomToolCallInputDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.function_call_arguments.delta") {
                    return .responseFunctionCallArgumentsDeltaEvent(try Microsoft.Azure.OpenAI.ResponseFunctionCallArgumentsDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.mcp_call_arguments.delta") {
                    return .responseMcpCallArgumentsDeltaEvent(try Microsoft.Azure.OpenAI.ResponseMCPCallArgumentsDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.mcp_call_arguments.done") {
                    return .responseMcpCallArgumentsDoneEvent(try Microsoft.Azure.OpenAI.ResponseMCPCallArgumentsDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.code_interpreter_call.completed") {
                    return .responseCodeInterpreterCallCompletedEvent(try Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallCompletedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.code_interpreter_call.in_progress") {
                    return .responseCodeInterpreterCallInProgressEvent(try Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallInProgressEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.code_interpreter_call.interpreting") {
                    return .responseCodeInterpreterCallInterpretingEvent(try Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallInterpretingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.file_search_call.completed") {
                    return .responseFileSearchCallCompletedEvent(try Microsoft.Azure.OpenAI.ResponseFileSearchCallCompletedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.file_search_call.in_progress") {
                    return .responseFileSearchCallInProgressEvent(try Microsoft.Azure.OpenAI.ResponseFileSearchCallInProgressEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.file_search_call.searching") {
                    return .responseFileSearchCallSearchingEvent(try Microsoft.Azure.OpenAI.ResponseFileSearchCallSearchingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.image_generation_call.completed") {
                    return .responseImageGenCallCompletedEvent(try Microsoft.Azure.OpenAI.ResponseImageGenCallCompletedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.image_generation_call.generating") {
                    return .responseImageGenCallGeneratingEvent(try Microsoft.Azure.OpenAI.ResponseImageGenCallGeneratingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.image_generation_call.in_progress") {
                    return .responseImageGenCallInProgressEvent(try Microsoft.Azure.OpenAI.ResponseImageGenCallInProgressEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.mcp_call.completed") {
                    return .responseMcpCallCompletedEvent(try Microsoft.Azure.OpenAI.ResponseMCPCallCompletedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.mcp_call.failed") {
                    return .responseMcpCallFailedEvent(try Microsoft.Azure.OpenAI.ResponseMCPCallFailedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.mcp_call.in_progress") {
                    return .responseMcpCallInProgressEvent(try Microsoft.Azure.OpenAI.ResponseMCPCallInProgressEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.mcp_list_tools.completed") {
                    return .responseMcpListToolsCompletedEvent(try Microsoft.Azure.OpenAI.ResponseMCPListToolsCompletedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.mcp_list_tools.failed") {
                    return .responseMcpListToolsFailedEvent(try Microsoft.Azure.OpenAI.ResponseMCPListToolsFailedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.mcp_list_tools.in_progress") {
                    return .responseMcpListToolsInProgressEvent(try Microsoft.Azure.OpenAI.ResponseMCPListToolsInProgressEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.output_item.added") {
                    return .responseOutputItemAddedEvent(try Microsoft.Azure.OpenAI.ResponseOutputItemAddedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.output_item.done") {
                    return .responseOutputItemDoneEvent(try Microsoft.Azure.OpenAI.ResponseOutputItemDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.web_search_call.completed") {
                    return .responseWebSearchCallCompletedEvent(try Microsoft.Azure.OpenAI.ResponseWebSearchCallCompletedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.web_search_call.in_progress") {
                    return .responseWebSearchCallInProgressEvent(try Microsoft.Azure.OpenAI.ResponseWebSearchCallInProgressEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.web_search_call.searching") {
                    return .responseWebSearchCallSearchingEvent(try Microsoft.Azure.OpenAI.ResponseWebSearchCallSearchingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.audio.transcript.delta") {
                    return .responseAudioTranscriptDeltaEvent(try Microsoft.Azure.OpenAI.ResponseAudioTranscriptDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.completed") { return .responseCompletedEvent(try Microsoft.Azure.OpenAI.ResponseCompletedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.created") { return .responseCreatedEvent(try Microsoft.Azure.OpenAI.ResponseCreatedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("error") { return .responseErrorEvent(try Microsoft.Azure.OpenAI.ResponseErrorEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.failed") { return .responseFailedEvent(try Microsoft.Azure.OpenAI.ResponseFailedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.in_progress") { return .responseInProgressEvent(try Microsoft.Azure.OpenAI.ResponseInProgressEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.incomplete") { return .responseIncompleteEvent(try Microsoft.Azure.OpenAI.ResponseIncompleteEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.queued") { return .responseQueuedEvent(try Microsoft.Azure.OpenAI.ResponseQueuedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.audio.delta") { return .responseAudioDeltaEvent(try Microsoft.Azure.OpenAI.ResponseAudioDeltaEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.audio.done") { return .responseAudioDoneEvent(try Microsoft.Azure.OpenAI.ResponseAudioDoneEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.audio.transcript.done") {
                    return .responseAudioTranscriptDoneEvent(try Microsoft.Azure.OpenAI.ResponseAudioTranscriptDoneEvent.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .responseAudioDoneEvent(let value): try Microsoft.Azure.OpenAI.ResponseAudioDoneEvent.coder.json(value)
                case .responseAudioTranscriptDeltaEvent(let value): try Microsoft.Azure.OpenAI.ResponseAudioTranscriptDeltaEvent.coder.json(value)
                case .responseAudioTranscriptDoneEvent(let value): try Microsoft.Azure.OpenAI.ResponseAudioTranscriptDoneEvent.coder.json(value)
                case .responseCodeInterpreterCallCodeDeltaEvent(let value): try Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallCodeDeltaEvent.coder.json(value)
                case .responseCodeInterpreterCallCodeDoneEvent(let value): try Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallCodeDoneEvent.coder.json(value)
                case .responseCodeInterpreterCallCompletedEvent(let value): try Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallCompletedEvent.coder.json(value)
                case .responseCodeInterpreterCallInProgressEvent(let value): try Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallInProgressEvent.coder.json(value)
                case .responseCodeInterpreterCallInterpretingEvent(let value): try Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallInterpretingEvent.coder.json(value)
                case .responseCompletedEvent(let value): try Microsoft.Azure.OpenAI.ResponseCompletedEvent.coder.json(value)
                case .responseContentPartAddedEvent(let value): try Microsoft.Azure.OpenAI.ResponseContentPartAddedEvent.coder.json(value)
                case .responseContentPartDoneEvent(let value): try Microsoft.Azure.OpenAI.ResponseContentPartDoneEvent.coder.json(value)
                case .responseCreatedEvent(let value): try Microsoft.Azure.OpenAI.ResponseCreatedEvent.coder.json(value)
                case .responseCustomToolCallInputDeltaEvent(let value): try Microsoft.Azure.OpenAI.ResponseCustomToolCallInputDeltaEvent.coder.json(value)
                case .responseCustomToolCallInputDoneEvent(let value): try Microsoft.Azure.OpenAI.ResponseCustomToolCallInputDoneEvent.coder.json(value)
                case .responseErrorEvent(let value): try Microsoft.Azure.OpenAI.ResponseErrorEvent.coder.json(value)
                case .responseFailedEvent(let value): try Microsoft.Azure.OpenAI.ResponseFailedEvent.coder.json(value)
                case .responseFileSearchCallCompletedEvent(let value): try Microsoft.Azure.OpenAI.ResponseFileSearchCallCompletedEvent.coder.json(value)
                case .responseFileSearchCallInProgressEvent(let value): try Microsoft.Azure.OpenAI.ResponseFileSearchCallInProgressEvent.coder.json(value)
                case .responseFileSearchCallSearchingEvent(let value): try Microsoft.Azure.OpenAI.ResponseFileSearchCallSearchingEvent.coder.json(value)
                case .responseFunctionCallArgumentsDeltaEvent(let value): try Microsoft.Azure.OpenAI.ResponseFunctionCallArgumentsDeltaEvent.coder.json(value)
                case .responseFunctionCallArgumentsDoneEvent(let value): try Microsoft.Azure.OpenAI.ResponseFunctionCallArgumentsDoneEvent.coder.json(value)
                case .responseImageGenCallCompletedEvent(let value): try Microsoft.Azure.OpenAI.ResponseImageGenCallCompletedEvent.coder.json(value)
                case .responseImageGenCallGeneratingEvent(let value): try Microsoft.Azure.OpenAI.ResponseImageGenCallGeneratingEvent.coder.json(value)
                case .responseImageGenCallInProgressEvent(let value): try Microsoft.Azure.OpenAI.ResponseImageGenCallInProgressEvent.coder.json(value)
                case .responseImageGenCallPartialImageEvent(let value): try Microsoft.Azure.OpenAI.ResponseImageGenCallPartialImageEvent.coder.json(value)
                case .responseInProgressEvent(let value): try Microsoft.Azure.OpenAI.ResponseInProgressEvent.coder.json(value)
                case .responseIncompleteEvent(let value): try Microsoft.Azure.OpenAI.ResponseIncompleteEvent.coder.json(value)
                case .responseMcpCallArgumentsDeltaEvent(let value): try Microsoft.Azure.OpenAI.ResponseMCPCallArgumentsDeltaEvent.coder.json(value)
                case .responseMcpCallArgumentsDoneEvent(let value): try Microsoft.Azure.OpenAI.ResponseMCPCallArgumentsDoneEvent.coder.json(value)
                case .responseMcpCallCompletedEvent(let value): try Microsoft.Azure.OpenAI.ResponseMCPCallCompletedEvent.coder.json(value)
                case .responseMcpCallFailedEvent(let value): try Microsoft.Azure.OpenAI.ResponseMCPCallFailedEvent.coder.json(value)
                case .responseMcpCallInProgressEvent(let value): try Microsoft.Azure.OpenAI.ResponseMCPCallInProgressEvent.coder.json(value)
                case .responseMcpListToolsCompletedEvent(let value): try Microsoft.Azure.OpenAI.ResponseMCPListToolsCompletedEvent.coder.json(value)
                case .responseMcpListToolsFailedEvent(let value): try Microsoft.Azure.OpenAI.ResponseMCPListToolsFailedEvent.coder.json(value)
                case .responseMcpListToolsInProgressEvent(let value): try Microsoft.Azure.OpenAI.ResponseMCPListToolsInProgressEvent.coder.json(value)
                case .responseOutputItemAddedEvent(let value): try Microsoft.Azure.OpenAI.ResponseOutputItemAddedEvent.coder.json(value)
                case .responseOutputItemDoneEvent(let value): try Microsoft.Azure.OpenAI.ResponseOutputItemDoneEvent.coder.json(value)
                case .responseOutputTextAnnotationAddedEvent(let value): try Microsoft.Azure.OpenAI.ResponseOutputTextAnnotationAddedEvent.coder.json(value)
                case .responseQueuedEvent(let value): try Microsoft.Azure.OpenAI.ResponseQueuedEvent.coder.json(value)
                case .responseReasoningSummaryPartAddedEvent(let value): try Microsoft.Azure.OpenAI.ResponseReasoningSummaryPartAddedEvent.coder.json(value)
                case .responseReasoningSummaryPartDoneEvent(let value): try Microsoft.Azure.OpenAI.ResponseReasoningSummaryPartDoneEvent.coder.json(value)
                case .responseReasoningSummaryTextDeltaEvent(let value): try Microsoft.Azure.OpenAI.ResponseReasoningSummaryTextDeltaEvent.coder.json(value)
                case .responseReasoningSummaryTextDoneEvent(let value): try Microsoft.Azure.OpenAI.ResponseReasoningSummaryTextDoneEvent.coder.json(value)
                case .responseReasoningTextDeltaEvent(let value): try Microsoft.Azure.OpenAI.ResponseReasoningTextDeltaEvent.coder.json(value)
                case .responseReasoningTextDoneEvent(let value): try Microsoft.Azure.OpenAI.ResponseReasoningTextDoneEvent.coder.json(value)
                case .responseRefusalDeltaEvent(let value): try Microsoft.Azure.OpenAI.ResponseRefusalDeltaEvent.coder.json(value)
                case .responseRefusalDoneEvent(let value): try Microsoft.Azure.OpenAI.ResponseRefusalDoneEvent.coder.json(value)
                case .responseTextDeltaEvent(let value): try Microsoft.Azure.OpenAI.ResponseTextDeltaEvent.coder.json(value)
                case .responseTextDoneEvent(let value): try Microsoft.Azure.OpenAI.ResponseTextDoneEvent.coder.json(value)
                case .responseWebSearchCallCompletedEvent(let value): try Microsoft.Azure.OpenAI.ResponseWebSearchCallCompletedEvent.coder.json(value)
                case .responseWebSearchCallInProgressEvent(let value): try Microsoft.Azure.OpenAI.ResponseWebSearchCallInProgressEvent.coder.json(value)
                case .responseWebSearchCallSearchingEvent(let value): try Microsoft.Azure.OpenAI.ResponseWebSearchCallSearchingEvent.coder.json(value)
                case .responseAudioDeltaEvent(let value): try Microsoft.Azure.OpenAI.ResponseAudioDeltaEvent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
