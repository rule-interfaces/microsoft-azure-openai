import JSON
import Microsoft_Azure_OpenAI_Types
import Testing

@Suite
struct `Microsoft.Azure.OpenAI.Examples Tests` {}

extension `Microsoft.Azure.OpenAI.Examples Tests` {
    @Test
    func `ContainerFileResource reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ContainerFileResource.self,
            #"""
            {
                "id": "cfile_682e0e8a43c88191a7978f477a09bdf5",
                "object": "container.file",
                "created_at": 1747848842,
                "bytes": 880,
                "container_id": "cntr_682e0e7318108198aa783fd921ff305e08e78805b9fdbb04",
                "path": "/mnt/data/88e12fa445d32636f190a0b33daed6cb-tsconfig.json",
                "source": "user"
            }
            """#
        )
    }

    @Test
    func `ContainerResource reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ContainerResource.self,
            #"""
            {
               "id": "cntr_682dfebaacac8198bbfe9c2474fb6f4a085685cbe3cb5863",
               "object": "container",
               "created_at": 1747844794,
               "status": "running",
               "expires_after": {
                 "anchor": "last_active_at",
                 "minutes": 20
               },
               "last_active_at": 1747844794,
               "memory_limit": "1g",
               "name": "My Container"
            }
            """#
        )
    }

    @Test
    func `CreateEvalCustomDataSourceConfig reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.CreateEvalCustomDataSourceConfig.self,
            #"""
            {
              "type": "custom",
              "item_schema": {
                "type": "object",
                "properties": {
                  "name": {"type": "string"},
                  "age": {"type": "integer"}
                },
                "required": ["name", "age"]
              },
              "include_sample_schema": true
            }
            """#
        )
    }

    @Test
    func `CreateEvalJsonlRunDataSource reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.CreateEvalJsonlRunDataSource.self,
            #"""
            {
             "type": "jsonl",
             "source": {
               "type": "file_id",
               "id": "file-9GYS6xbkWgWhmE7VoLUWFg"
             }
            }
            """#
        )
    }

    @Test
    func `CreateEvalLabelModelGrader reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.CreateEvalLabelModelGrader.self,
            #"""
            {
              "type": "label_model",
              "model": "gpt-4o-2024-08-06",
              "input": [
                {
                  "role": "system",
                  "content": "Classify the sentiment of the following statement as one of 'positive', 'neutral', or 'negative'"
                },
                {
                  "role": "user",
                  "content": "Statement: {{item.response}}"
                }
              ],
              "passing_labels": ["positive"],
              "labels": ["positive", "neutral", "negative"],
              "name": "Sentiment label grader"
            }
            """#
        )
    }

    @Test
    func `CreateEvalLogsDataSourceConfig reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.CreateEvalLogsDataSourceConfig.self,
            #"""
            {
              "type": "logs",
              "metadata": {
                "use_case": "customer_support_agent"
              }
            }
            """#
        )
    }

    @Test
    func `CreateEvalStoredCompletionsDataSourceConfig reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.CreateEvalStoredCompletionsDataSourceConfig.self,
            #"""
            {
              "type": "stored_completions",
              "metadata": {
                "use_case": "customer_support_agent"
              }
            }
            """#
        )
    }

    @Test
    func `EvalApiError reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.EvalApiError.self,
            #"""
            {
              "code": "internal_error",
              "message": "The eval run failed due to an internal error."
            }
            """#
        )
    }

    @Test
    func `EvalResponsesSource reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.EvalResponsesSource.self,
            #"""
            {
              "type": "responses",
              "model": "gpt-4o-mini-2024-07-18",
              "temperature": 0.7,
              "top_p": 1.0,
              "users": ["user1", "user2"],
              "tools": ["tool1", "tool2"],
              "instructions_search": "You are a coding assistant"
            }
            """#
        )
    }

    @Test
    func `EvalStoredCompletionsSource reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.EvalStoredCompletionsSource.self,
            #"""
            {
              "type": "stored_completions",
              "model": "gpt-4o",
              "created_after": 1668124800,
              "created_before": 1668124900,
              "limit": 100,
              "metadata": {}
            }
            """#
        )
    }

    @Test
    func `FineTuningCheckpointPermission reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.FineTuningCheckpointPermission.self,
            #"""
            {
              "object": "checkpoint.permission",
              "id": "cp_zc4Q7MP6XxulcVzj4MZdwsAB",
              "created_at": 1712211699,
              "project_id": "proj_abGMw1llN8IrBb6SvvY5A1iH"
            }
            """#
        )
    }

    @Test
    func `FineTuningJob reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.FineTuningJob.self,
            #"""
            {
              "object": "fine_tuning.job",
              "id": "ftjob-abc123",
              "model": "davinci-002",
              "created_at": 1692661014,
              "finished_at": 1692661190,
              "fine_tuned_model": "ft:davinci-002:my-org:custom_suffix:7q8mpxmy",
              "organization_id": "org-123",
              "result_files": [
                  "file-abc123"
              ],
              "status": "succeeded",
              "validation_file": null,
              "training_file": "file-abc123",
              "hyperparameters": {
                  "n_epochs": 4,
                  "batch_size": 1,
                  "learning_rate_multiplier": 1.0
              },
              "trained_tokens": 5768,
              "integrations": [],
              "seed": 0,
              "estimated_finish": 0,
              "method": {
                "type": "supervised",
                "supervised": {
                  "hyperparameters": {
                    "n_epochs": 4,
                    "batch_size": 1,
                    "learning_rate_multiplier": 1.0
                  }
                }
              },
              "metadata": {
                "key": "value"
              }
            }
            """#
        )
    }

    @Test
    func `FineTuningJobCheckpoint reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.FineTuningJobCheckpoint.self,
            #"""
            {
              "object": "fine_tuning.job.checkpoint",
              "id": "ftckpt_qtZ5Gyk4BLq1SfLFWp3RtO3P",
              "created_at": 1712211699,
              "fine_tuned_model_checkpoint": "ft:gpt-4o-mini-2024-07-18:my-org:custom_suffix:9ABel2dg:ckpt-step-88",
              "fine_tuning_job_id": "ftjob-fpbNQ3H1GrMehXRf8cO97xTN",
              "metrics": {
                "step": 88,
                "train_loss": 0.478,
                "train_mean_token_accuracy": 0.924,
                "valid_loss": 10.112,
                "valid_mean_token_accuracy": 0.145,
                "full_valid_loss": 0.567,
                "full_valid_mean_token_accuracy": 0.944
              },
              "step_number": 88
            }
            """#
        )
    }

    @Test
    func `GraderMulti reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.GraderMulti.self,
            #"""
            {
              "type": "multi",
              "name": "example multi grader",
              "graders": [
                {
                  "type": "text_similarity",
                  "name": "example text similarity grader",
                  "input": "The graded text",
                  "reference": "The reference text",
                  "evaluation_metric": "fuzzy_match"
                },
                {
                  "type": "string_check",
                  "name": "Example string check grader",
                  "input": "{{sample.output_text}}",
                  "reference": "{{item.label}}",
                  "operation": "eq"
                }
              ],
              "calculate_output": "0.5 * text_similarity_score +  0.5 * string_check_score)"
            }
            """#
        )
    }

    @Test
    func `GraderStringCheck reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.GraderStringCheck.self,
            #"""
            {
              "type": "string_check",
              "name": "Example string check grader",
              "input": "{{sample.output_text}}",
              "reference": "{{item.label}}",
              "operation": "eq"
            }
            """#
        )
    }

    @Test
    func `GraderTextSimilarity reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.GraderTextSimilarity.self,
            #"""
            {
              "type": "text_similarity",
              "name": "Example text similarity grader",
              "input": "{{sample.output_text}}",
              "reference": "{{item.label}}",
              "evaluation_metric": "fuzzy_match"
            }
            """#
        )
    }

    @Test
    func `Model reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.Model.self,
            #"""
            {
              "id": "VAR_chat_model_id",
              "object": "model",
              "created": 1686935002,
              "owned_by": "openai"
            }
            """#
        )
    }

    @Test
    func `ResponseAudioDoneEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseAudioDoneEvent.self,
            #"""
            {
              "type": "response.audio.done",
              "response_id": "resp-123",
              "sequence_number": 1
            }
            """#
        )
    }

    @Test
    func `ResponseAudioTranscriptDeltaEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseAudioTranscriptDeltaEvent.self,
            #"""
            {
              "type": "response.audio.transcript.delta",
              "response_id": "resp_123",
              "delta": " ... partial transcript ... ",
              "sequence_number": 1
            }
            """#
        )
    }

    @Test
    func `ResponseAudioTranscriptDoneEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseAudioTranscriptDoneEvent.self,
            #"""
            {
              "type": "response.audio.transcript.done",
              "response_id": "resp_123",
              "sequence_number": 1
            }
            """#
        )
    }

    @Test
    func `ResponseCodeInterpreterCallCodeDeltaEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallCodeDeltaEvent.self,
            #"""
            {
              "type": "response.code_interpreter_call_code.delta",
              "output_index": 0,
              "item_id": "ci_12345",
              "delta": "print('Hello, world')",
              "sequence_number": 1
            }
            """#
        )
    }

    @Test
    func `ResponseCodeInterpreterCallCodeDoneEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallCodeDoneEvent.self,
            #"""
            {
              "type": "response.code_interpreter_call_code.done",
              "output_index": 3,
              "item_id": "ci_12345",
              "code": "print('done')",
              "sequence_number": 1
            }
            """#
        )
    }

    @Test
    func `ResponseCodeInterpreterCallCompletedEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallCompletedEvent.self,
            #"""
            {
              "type": "response.code_interpreter_call.completed",
              "output_index": 5,
              "item_id": "ci_12345",
              "sequence_number": 1
            }
            """#
        )
    }

    @Test
    func `ResponseCodeInterpreterCallInProgressEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallInProgressEvent.self,
            #"""
            {
              "type": "response.code_interpreter_call.in_progress",
              "output_index": 0,
              "item_id": "ci_12345",
              "sequence_number": 1
            }
            """#
        )
    }

    @Test
    func `ResponseCodeInterpreterCallInterpretingEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallInterpretingEvent.self,
            #"""
            {
              "type": "response.code_interpreter_call.interpreting",
              "output_index": 4,
              "item_id": "ci_12345",
              "sequence_number": 1
            }
            """#
        )
    }

    @Test
    func `ResponseCreatedEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseCreatedEvent.self,
            #"""
            {
              "type": "response.created",
              "response": {
                "id": "resp_67ccfcdd16748190a91872c75d38539e09e4d4aac714747c",
                "object": "response",
                "created_at": 1741487325,
                "status": "in_progress",
                "completed_at": null,
                "error": null,
                "incomplete_details": null,
                "instructions": null,
                "max_output_tokens": null,
                "model": "gpt-4o-2024-08-06",
                "output": [],
                "parallel_tool_calls": true,
                "previous_response_id": null,
                "reasoning": {
                  "effort": null,
                  "summary": null
                },
                "store": true,
                "temperature": 1,
                "text": {
                  "format": {
                    "type": "text"
                  }
                },
                "tool_choice": "auto",
                "tools": [],
                "top_p": 1,
                "truncation": "disabled",
                "usage": null,
                "user": null,
                "metadata": {}
              },
              "sequence_number": 1
            }
            """#
        )
    }

    @Test
    func `ResponseErrorEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseErrorEvent.self,
            #"""
            {
              "type": "error",
              "code": "ERR_SOMETHING",
              "message": "Something went wrong",
              "param": null,
              "sequence_number": 1
            }
            """#
        )
    }

    @Test
    func `ResponseFileSearchCallCompletedEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseFileSearchCallCompletedEvent.self,
            #"""
            {
              "type": "response.file_search_call.completed",
              "output_index": 0,
              "item_id": "fs_123",
              "sequence_number": 1
            }
            """#
        )
    }

    @Test
    func `ResponseFileSearchCallInProgressEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseFileSearchCallInProgressEvent.self,
            #"""
            {
              "type": "response.file_search_call.in_progress",
              "output_index": 0,
              "item_id": "fs_123",
              "sequence_number": 1
            }
            """#
        )
    }

    @Test
    func `ResponseFileSearchCallSearchingEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseFileSearchCallSearchingEvent.self,
            #"""
            {
              "type": "response.file_search_call.searching",
              "output_index": 0,
              "item_id": "fs_123",
              "sequence_number": 1
            }
            """#
        )
    }

    @Test
    func `ResponseImageGenCallCompletedEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseImageGenCallCompletedEvent.self,
            #"""
            {
              "type": "response.image_generation_call.completed",
              "output_index": 0,
              "item_id": "item-123",
              "sequence_number": 1
            }
            """#
        )
    }

    @Test
    func `ResponseImageGenCallGeneratingEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseImageGenCallGeneratingEvent.self,
            #"""
            {
              "type": "response.image_generation_call.generating",
              "output_index": 0,
              "item_id": "item-123",
              "sequence_number": 0
            }
            """#
        )
    }

    @Test
    func `ResponseImageGenCallInProgressEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseImageGenCallInProgressEvent.self,
            #"""
            {
              "type": "response.image_generation_call.in_progress",
              "output_index": 0,
              "item_id": "item-123",
              "sequence_number": 0
            }
            """#
        )
    }

    @Test
    func `ResponseImageGenCallPartialImageEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseImageGenCallPartialImageEvent.self,
            #"""
            {
              "type": "response.image_generation_call.partial_image",
              "output_index": 0,
              "item_id": "item-123",
              "sequence_number": 0,
              "partial_image_index": 0,
              "partial_image_b64": "..."
            }
            """#
        )
    }

    @Test
    func `ResponseInProgressEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseInProgressEvent.self,
            #"""
            {
              "type": "response.in_progress",
              "response": {
                "id": "resp_67ccfcdd16748190a91872c75d38539e09e4d4aac714747c",
                "object": "response",
                "created_at": 1741487325,
                "status": "in_progress",
                "completed_at": null,
                "error": null,
                "incomplete_details": null,
                "instructions": null,
                "max_output_tokens": null,
                "model": "gpt-4o-2024-08-06",
                "output": [],
                "parallel_tool_calls": true,
                "previous_response_id": null,
                "reasoning": {
                  "effort": null,
                  "summary": null
                },
                "store": true,
                "temperature": 1,
                "text": {
                  "format": {
                    "type": "text"
                  }
                },
                "tool_choice": "auto",
                "tools": [],
                "top_p": 1,
                "truncation": "disabled",
                "usage": null,
                "user": null,
                "metadata": {}
              },
              "sequence_number": 1
            }
            """#
        )
    }

    @Test
    func `ResponseItemList reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseItemList.self,
            #"""
            {
              "object": "list",
              "data": [
                {
                  "id": "msg_abc123",
                  "type": "message",
                  "role": "user",
                  "content": [
                    {
                      "type": "input_text",
                      "text": "Tell me a three sentence bedtime story about a unicorn."
                    }
                  ]
                }
              ],
              "first_id": "msg_abc123",
              "last_id": "msg_abc123",
              "has_more": false
            }
            """#
        )
    }

    @Test
    func `ResponseMCPCallArgumentsDeltaEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseMCPCallArgumentsDeltaEvent.self,
            #"""
            {
              "type": "response.mcp_call_arguments.delta",
              "output_index": 0,
              "item_id": "item-abc",
              "delta": "{",
              "sequence_number": 1
            }
            """#
        )
    }

    @Test
    func `ResponseMCPCallCompletedEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseMCPCallCompletedEvent.self,
            #"""
            {
              "type": "response.mcp_call.completed",
              "sequence_number": 1,
              "item_id": "mcp_682d437d90a88191bf88cd03aae0c3e503937d5f622d7a90",
              "output_index": 0
            }
            """#
        )
    }

    @Test
    func `ResponseMCPCallFailedEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseMCPCallFailedEvent.self,
            #"""
            {
              "type": "response.mcp_call.failed",
              "sequence_number": 1,
              "item_id": "mcp_682d437d90a88191bf88cd03aae0c3e503937d5f622d7a90",
              "output_index": 0
            }
            """#
        )
    }

    @Test
    func `ResponseMCPCallInProgressEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseMCPCallInProgressEvent.self,
            #"""
            {
              "type": "response.mcp_call.in_progress",
              "sequence_number": 1,
              "output_index": 0,
              "item_id": "mcp_682d437d90a88191bf88cd03aae0c3e503937d5f622d7a90"
            }
            """#
        )
    }

    @Test
    func `ResponseMCPListToolsCompletedEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseMCPListToolsCompletedEvent.self,
            #"""
            {
              "type": "response.mcp_list_tools.completed",
              "sequence_number": 1,
              "output_index": 0,
              "item_id": "mcpl_682d4379df088191886b70f4ec39f90403937d5f622d7a90"
            }
            """#
        )
    }

    @Test
    func `ResponseMCPListToolsFailedEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseMCPListToolsFailedEvent.self,
            #"""
            {
              "type": "response.mcp_list_tools.failed",
              "sequence_number": 1,
              "output_index": 0,
              "item_id": "mcpl_682d4379df088191886b70f4ec39f90403937d5f622d7a90"
            }
            """#
        )
    }

    @Test
    func `ResponseMCPListToolsInProgressEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseMCPListToolsInProgressEvent.self,
            #"""
            {
              "type": "response.mcp_list_tools.in_progress",
              "sequence_number": 1,
              "output_index": 0,
              "item_id": "mcpl_682d4379df088191886b70f4ec39f90403937d5f622d7a90"
            }
            """#
        )
    }

    @Test
    func `ResponseOutputItemAddedEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseOutputItemAddedEvent.self,
            #"""
            {
              "type": "response.output_item.added",
              "output_index": 0,
              "item": {
                "id": "msg_123",
                "status": "in_progress",
                "type": "message",
                "role": "assistant",
                "content": []
              },
              "sequence_number": 1
            }
            """#
        )
    }

    @Test
    func `ResponseOutputItemDoneEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseOutputItemDoneEvent.self,
            #"""
            {
              "type": "response.output_item.done",
              "output_index": 0,
              "item": {
                "id": "msg_123",
                "status": "completed",
                "type": "message",
                "role": "assistant",
                "content": [
                  {
                    "type": "output_text",
                    "text": "In a shimmering forest under a sky full of stars, a lonely unicorn named Lila discovered a hidden pond that glowed with moonlight. Every night, she would leave sparkling, magical flowers by the water's edge, hoping to share her beauty with others. One enchanting evening, she woke to find a group of friendly animals gathered around, eager to be friends and share in her magic.",
                    "annotations": []
                  }
                ]
              },
              "sequence_number": 1
            }
            """#
        )
    }

    @Test
    func `ResponseOutputTextAnnotationAddedEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseOutputTextAnnotationAddedEvent.self,
            #"""
            {
              "type": "response.output_text.annotation.added",
              "item_id": "item-abc",
              "output_index": 0,
              "content_index": 0,
              "annotation_index": 0,
              "annotation": {
                "type": "text_annotation",
                "text": "This is a test annotation",
                "start": 0,
                "end": 10
              },
              "sequence_number": 1
            }
            """#
        )
    }

    @Test
    func `ResponseReasoningSummaryPartAddedEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseReasoningSummaryPartAddedEvent.self,
            #"""
            {
              "type": "response.reasoning_summary_part.added",
              "item_id": "rs_6806bfca0b2481918a5748308061a2600d3ce51bdffd5476",
              "output_index": 0,
              "summary_index": 0,
              "part": {
                "type": "summary_text",
                "text": ""
              },
              "sequence_number": 1
            }
            """#
        )
    }

    @Test
    func `ResponseReasoningTextDeltaEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseReasoningTextDeltaEvent.self,
            #"""
            {
              "type": "response.reasoning_text.delta",
              "item_id": "rs_123",
              "output_index": 0,
              "content_index": 0,
              "delta": "The",
              "sequence_number": 1
            }
            """#
        )
    }

    @Test
    func `ResponseReasoningTextDoneEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseReasoningTextDoneEvent.self,
            #"""
            {
              "type": "response.reasoning_text.done",
              "item_id": "rs_123",
              "output_index": 0,
              "content_index": 0,
              "text": "The user is asking...",
              "sequence_number": 4
            }
            """#
        )
    }

    @Test
    func `ResponseRefusalDeltaEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseRefusalDeltaEvent.self,
            #"""
            {
              "type": "response.refusal.delta",
              "item_id": "msg_123",
              "output_index": 0,
              "content_index": 0,
              "delta": "refusal text so far",
              "sequence_number": 1
            }
            """#
        )
    }

    @Test
    func `ResponseRefusalDoneEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseRefusalDoneEvent.self,
            #"""
            {
              "type": "response.refusal.done",
              "item_id": "item-abc",
              "output_index": 1,
              "content_index": 2,
              "refusal": "final refusal text",
              "sequence_number": 1
            }
            """#
        )
    }

    @Test
    func `ResponseWebSearchCallCompletedEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseWebSearchCallCompletedEvent.self,
            #"""
            {
              "type": "response.web_search_call.completed",
              "output_index": 0,
              "item_id": "ws_123",
              "sequence_number": 0
            }
            """#
        )
    }

    @Test
    func `ResponseWebSearchCallInProgressEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseWebSearchCallInProgressEvent.self,
            #"""
            {
              "type": "response.web_search_call.in_progress",
              "output_index": 0,
              "item_id": "ws_123",
              "sequence_number": 0
            }
            """#
        )
    }

    @Test
    func `ResponseWebSearchCallSearchingEvent reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ResponseWebSearchCallSearchingEvent.self,
            #"""
            {
              "type": "response.web_search_call.searching",
              "output_index": 0,
              "item_id": "ws_123",
              "sequence_number": 0
            }
            """#
        )
    }

    @Test
    func `RunObject reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.RunObject.self,
            #"""
            {
              "id": "run_abc123",
              "object": "thread.run",
              "created_at": 1698107661,
              "assistant_id": "asst_abc123",
              "thread_id": "thread_abc123",
              "status": "completed",
              "started_at": 1699073476,
              "expires_at": null,
              "cancelled_at": null,
              "failed_at": null,
              "completed_at": 1699073498,
              "last_error": null,
              "model": "gpt-4o",
              "instructions": null,
              "tools": [{"type": "file_search"}, {"type": "code_interpreter"}],
              "metadata": {},
              "incomplete_details": null,
              "usage": {
                "prompt_tokens": 123,
                "completion_tokens": 456,
                "total_tokens": 579
              },
              "temperature": 1.0,
              "top_p": 1.0,
              "max_prompt_tokens": 1000,
              "max_completion_tokens": 1000,
              "truncation_strategy": {
                "type": "auto",
                "last_messages": null
              },
              "response_format": "auto",
              "tool_choice": "auto",
              "parallel_tool_calls": true
            }
            """#
        )
    }

    @Test
    func `RunStepObject reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.RunStepObject.self,
            #"""
            {
              "id": "step_abc123",
              "object": "thread.run.step",
              "created_at": 1699063291,
              "run_id": "run_abc123",
              "assistant_id": "asst_abc123",
              "thread_id": "thread_abc123",
              "type": "message_creation",
              "status": "completed",
              "cancelled_at": null,
              "completed_at": 1699063291,
              "expired_at": null,
              "failed_at": null,
              "last_error": null,
              "step_details": {
                "type": "message_creation",
                "message_creation": {
                  "message_id": "msg_abc123"
                }
              },
              "usage": {
                "prompt_tokens": 123,
                "completion_tokens": 456,
                "total_tokens": 579
              }
            }
            """#
        )
    }

    @Test
    func `ThreadObject reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.ThreadObject.self,
            #"""
            {
              "id": "thread_abc123",
              "object": "thread",
              "created_at": 1698107661,
              "metadata": {}
            }
            """#
        )
    }

    @Test
    func `VectorStoreFileBatchObject reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.VectorStoreFileBatchObject.self,
            #"""
            {
              "id": "vsfb_123",
              "object": "vector_store.files_batch",
              "created_at": 1698107661,
              "vector_store_id": "vs_abc123",
              "status": "completed",
              "file_counts": {
                "in_progress": 0,
                "completed": 100,
                "failed": 0,
                "cancelled": 0,
                "total": 100
              }
            }
            """#
        )
    }

    @Test
    func `VectorStoreFileObject reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.VectorStoreFileObject.self,
            #"""
            {
              "id": "file-abc123",
              "object": "vector_store.file",
              "usage_bytes": 1234,
              "created_at": 1698107661,
              "vector_store_id": "vs_abc123",
              "status": "completed",
              "last_error": null,
              "chunking_strategy": {
                "type": "static",
                "static": {
                  "max_chunk_size_tokens": 800,
                  "chunk_overlap_tokens": 400
                }
              }
            }
            """#
        )
    }

    @Test
    func `VectorStoreObject reads and writes the description's example`() throws {
        try expectRoundTrip(
            Microsoft.Azure.OpenAI.VectorStoreObject.self,
            #"""
            {
              "id": "vs_123",
              "object": "vector_store",
              "created_at": 1698107661,
              "usage_bytes": 123456,
              "last_active_at": 1698107661,
              "name": "my_vector_store",
              "status": "completed",
              "file_counts": {
                "in_progress": 0,
                "completed": 100,
                "cancelled": 0,
                "failed": 0,
                "total": 100
              },
              "last_used_at": 1698107661
            }
            """#
        )
    }
}

private func expectRoundTrip<Value: JSON.Coded>(
    _ type: Value.Type,
    _ text: String,
    sourceLocation: SourceLocation = #_sourceLocation
) throws {
    let written = try Value.coder.json(try Value.coder.parse(text))
    let (ours, theirs) = (try known(written).serialize(), try known(JSON.parse(text)).serialize())
    #expect(ours == theirs, "\(ours) <> \(theirs)", sourceLocation: sourceLocation)
}

private func known(_ json: JSON) throws(JSON.Error) -> JSON {
    if let members = json.object {
        return .object(
            try members.filter { !$0.value.isNull }
                .sorted { $0.key < $1.key }
                .map { member throws(JSON.Error) in (member.key, try known(member.value)) }
        )
    }
    if let elements = json.array { return .array(try elements.map(known)) }
    if json.isNumber { return JSON.number(try Double.coder.parse(json: json)) ?? json }
    return json
}
