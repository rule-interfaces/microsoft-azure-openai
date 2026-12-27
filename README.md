# microsoft-azure-openai

An unofficial interface for the Microsoft API. Not affiliated with or endorsed by Microsoft.

Azure OpenAI's API in Microsoft Foundry as a typed interface.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/microsoft-azure-openai", branch: "main")`
- `.product(name: "Microsoft Azure OpenAI", package: "microsoft-azure-openai")`
- `.product(name: "Microsoft Azure OpenAI HTTP Client", package: "microsoft-azure-openai")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Microsoft Azure OpenAI Test Support", package: "microsoft-azure-openai")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Microsoft Azure OpenAI` (library)
- `Microsoft Azure OpenAI HTTP Client` (library)
- `Microsoft Azure OpenAI Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `MicrosoftAzureOpenAIContracts.API.Batches`

- `list(_:)`: `GET /batches`
- `create(_:)`: `POST /batches`
- `get(batchId:)`: `GET /batches/{batchId}`
- `cancel(batchId:)`: `POST /batches/{batchId}/cancel`

### `MicrosoftAzureOpenAIContracts.API.Chat.Completions`

- `createStream(_:)`: `POST /chat/completions`
- `create(_:)`: `POST /chat/completions`

### `MicrosoftAzureOpenAIContracts.API.Completions`

- `createStream(_:)`: `POST /completions`
- `create(_:)`: `POST /completions`

### `MicrosoftAzureOpenAIContracts.API.Containers`

- `list(_:)`: `GET /containers`
- `create(_:)`: `POST /containers`
- `get(containerId:)`: `GET /containers/{containerId}`
- `delete(containerId:)`: `DELETE /containers/{containerId}`

### `MicrosoftAzureOpenAIContracts.API.Containers.Files`

- `list(containerId:_:)`: `GET /containers/{containerId}/files`
- `create(containerId:_:)`: `POST /containers/{containerId}/files`
- `get(containerId:fileId:)`: `GET /containers/{containerId}/files/{fileId}`
- `delete(containerId:fileId:)`: `DELETE /containers/{containerId}/files/{fileId}`

### `MicrosoftAzureOpenAIContracts.API.Containers.Files.Content`

- `get(containerId:fileId:)`: `GET /containers/{containerId}/files/{fileId}/content`

### `MicrosoftAzureOpenAIContracts.API.Conversations`

- `create(_:)`: `POST /conversations`
- `get(conversationId:)`: `GET /conversations/{conversationId}`
- `update(conversationId:_:)`: `POST /conversations/{conversationId}`
- `delete(conversationId:)`: `DELETE /conversations/{conversationId}`

### `MicrosoftAzureOpenAIContracts.API.Conversations.Items`

- `list(conversationId:_:)`: `GET /conversations/{conversationId}/items`
- `create(conversationId:_:_:)`: `POST /conversations/{conversationId}/items`
- `get(conversationId:itemId:_:)`: `GET /conversations/{conversationId}/items/{itemId}`
- `delete(conversationId:itemId:)`: `DELETE /conversations/{conversationId}/items/{itemId}`

### `MicrosoftAzureOpenAIContracts.API.Embeddings`

- `create(_:)`: `POST /embeddings`

### `MicrosoftAzureOpenAIContracts.API.Evals`

- `list(_:)`: `GET /evals`
- `create(_:)`: `POST /evals`
- `get(evalId:)`: `GET /evals/{evalId}`
- `update(evalId:_:)`: `POST /evals/{evalId}`
- `delete(evalId:)`: `DELETE /evals/{evalId}`

### `MicrosoftAzureOpenAIContracts.API.Evals.Runs`

- `list(evalId:_:)`: `GET /evals/{evalId}/runs`
- `create(evalId:_:)`: `POST /evals/{evalId}/runs`
- `get(evalId:runId:)`: `GET /evals/{evalId}/runs/{runId}`
- `cancel(evalId:runId:)`: `POST /evals/{evalId}/runs/{runId}`
- `delete(evalId:runId:)`: `DELETE /evals/{evalId}/runs/{runId}`

### `MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems`

- `list(evalId:runId:_:)`: `GET /evals/{evalId}/runs/{runId}/output_items`
- `get(evalId:runId:outputItemId:)`: `GET /evals/{evalId}/runs/{runId}/output_items/{outputItemId}`

### `MicrosoftAzureOpenAIContracts.API.Files`

- `list(_:)`: `GET /files`
- `create(_:)`: `POST /files`
- `get(fileId:)`: `GET /files/{fileId}`
- `delete(fileId:)`: `DELETE /files/{fileId}`

### `MicrosoftAzureOpenAIContracts.API.Files.Content`

- `get(fileId:)`: `GET /files/{fileId}/content`

### `MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Run`

- `create(_:)`: `POST /fine_tuning/alpha/graders/run`

### `MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Validate`

- `create(_:)`: `POST /fine_tuning/alpha/graders/validate`

### `MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions`

- `list(fineTunedModelCheckpoint:_:)`: `GET /fine_tuning/checkpoints/{fineTunedModelCheckpoint}/permissions`
- `create(fineTunedModelCheckpoint:_:)`: `POST /fine_tuning/checkpoints/{fineTunedModelCheckpoint}/permissions`
- `delete(fineTunedModelCheckpoint:permissionId:)`: `DELETE /fine_tuning/checkpoints/{fineTunedModelCheckpoint}/permissions/{permissionId}`

### `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs`

- `list(_:)`: `GET /fine_tuning/jobs`
- `create(_:)`: `POST /fine_tuning/jobs`
- `get(fineTuningJobId:)`: `GET /fine_tuning/jobs/{fineTuningJobId}`
- `cancel(fineTuningJobId:)`: `POST /fine_tuning/jobs/{fineTuningJobId}/cancel`
- `pause(fineTuningJobId:)`: `POST /fine_tuning/jobs/{fineTuningJobId}/pause`
- `resume(fineTuningJobId:)`: `POST /fine_tuning/jobs/{fineTuningJobId}/resume`

### `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints`

- `list(fineTuningJobId:_:)`: `GET /fine_tuning/jobs/{fineTuningJobId}/checkpoints`

### `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy`

- `get(fineTuningJobId:fineTuningCheckpointId:_:)`: `GET /fine_tuning/jobs/{fineTuningJobId}/checkpoints/{fineTuningCheckpointId}/copy`
- `create(fineTuningJobId:fineTuningCheckpointId:_:_:)`: `POST /fine_tuning/jobs/{fineTuningJobId}/checkpoints/{fineTuningCheckpointId}/copy`

### `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Events`

- `list(fineTuningJobId:_:)`: `GET /fine_tuning/jobs/{fineTuningJobId}/events`

### `MicrosoftAzureOpenAIContracts.API.Models`

- `list()`: `GET /models`
- `get(model:)`: `GET /models/{model}`
- `delete(model:)`: `DELETE /models/{model}`

### `MicrosoftAzureOpenAIContracts.API.Realtime.Calls`

- `create(_:)`: `POST /realtime/calls`
- `accept(callId:_:)`: `POST /realtime/calls/{callId}/accept`
- `hangup(callId:)`: `POST /realtime/calls/{callId}/hangup`
- `refer(callId:_:)`: `POST /realtime/calls/{callId}/refer`
- `reject(callId:_:)`: `POST /realtime/calls/{callId}/reject`

### `MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets`

- `create(_:)`: `POST /realtime/client_secrets`

### `MicrosoftAzureOpenAIContracts.API.Realtime.Sessions`

- `create(_:)`: `POST /realtime/sessions`

### `MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions`

- `create(_:)`: `POST /realtime/transcription_sessions`

### `MicrosoftAzureOpenAIContracts.API.Responses`

- `createStream(_:)`: `POST /responses`
- `create(_:)`: `POST /responses`
- `getStream(responseId:_:)`: `GET /responses/{responseId}?stream=true`
- `get(responseId:_:)`: `GET /responses/{responseId}`
- `delete(responseId:)`: `DELETE /responses/{responseId}`
- `cancel(responseId:)`: `POST /responses/{responseId}/cancel`

### `MicrosoftAzureOpenAIContracts.API.Responses.InputItems`

- `list(responseId:_:)`: `GET /responses/{responseId}/input_items`

### `MicrosoftAzureOpenAIContracts.API.Threads`

- `create(_:)`: `POST /threads`
- `get(threadId:)`: `GET /threads/{threadId}`
- `update(threadId:_:)`: `POST /threads/{threadId}`
- `delete(threadId:)`: `DELETE /threads/{threadId}`

### `MicrosoftAzureOpenAIContracts.API.Threads.Messages`

- `list(threadId:_:)`: `GET /threads/{threadId}/messages`
- `create(threadId:_:)`: `POST /threads/{threadId}/messages`
- `get(threadId:messageId:)`: `GET /threads/{threadId}/messages/{messageId}`
- `update(threadId:messageId:_:)`: `POST /threads/{threadId}/messages/{messageId}`
- `delete(threadId:messageId:)`: `DELETE /threads/{threadId}/messages/{messageId}`

### `MicrosoftAzureOpenAIContracts.API.Threads.Runs`

- `create(_:)`: `POST /threads/runs`
- `list(threadId:_:)`: `GET /threads/{threadId}/runs`
- `create(threadId:_:)`: `POST /threads/{threadId}/runs`
- `get(threadId:runId:)`: `GET /threads/{threadId}/runs/{runId}`
- `update(threadId:runId:_:)`: `POST /threads/{threadId}/runs/{runId}`
- `cancel(threadId:runId:)`: `POST /threads/{threadId}/runs/{runId}/cancel`
- `submitToolOutputs(threadId:runId:_:)`: `POST /threads/{threadId}/runs/{runId}/submit_tool_outputs`

### `MicrosoftAzureOpenAIContracts.API.Threads.Runs.Steps`

- `list(threadId:runId:_:)`: `GET /threads/{threadId}/runs/{runId}/steps`
- `get(threadId:runId:stepId:)`: `GET /threads/{threadId}/runs/{runId}/steps/{stepId}`

### `MicrosoftAzureOpenAIContracts.API.VectorStores`

- `list(_:)`: `GET /vector_stores`
- `create(_:)`: `POST /vector_stores`
- `get(vectorStoreId:)`: `GET /vector_stores/{vectorStoreId}`
- `update(vectorStoreId:_:)`: `POST /vector_stores/{vectorStoreId}`
- `delete(vectorStoreId:)`: `DELETE /vector_stores/{vectorStoreId}`
- `search(vectorStoreId:_:)`: `POST /vector_stores/{vectorStoreId}/search`

### `MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches`

- `create(vectorStoreId:_:)`: `POST /vector_stores/{vectorStoreId}/file_batches`
- `get(vectorStoreId:batchId:)`: `GET /vector_stores/{vectorStoreId}/file_batches/{batchId}`
- `cancel(vectorStoreId:batchId:)`: `POST /vector_stores/{vectorStoreId}/file_batches/{batchId}/cancel`

### `MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files`

- `list(vectorStoreId:batchId:_:)`: `GET /vector_stores/{vectorStoreId}/file_batches/{batchId}/files`

### `MicrosoftAzureOpenAIContracts.API.VectorStores.Files`

- `list(vectorStoreId:_:)`: `GET /vector_stores/{vectorStoreId}/files`
- `create(vectorStoreId:_:)`: `POST /vector_stores/{vectorStoreId}/files`
- `get(vectorStoreId:fileId:)`: `GET /vector_stores/{vectorStoreId}/files/{fileId}`
- `update(vectorStoreId:fileId:_:)`: `POST /vector_stores/{vectorStoreId}/files/{fileId}`
- `delete(vectorStoreId:fileId:)`: `DELETE /vector_stores/{vectorStoreId}/files/{fileId}`

### `MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Content`

- `get(vectorStoreId:fileId:)`: `GET /vector_stores/{vectorStoreId}/files/{fileId}/content`

## Laws

- `Microsoft.Azure.OpenAI.API.Laws.reads(_:)`

## Left out

- The streams of a run (`threads.runs.create` and `submitToolOutputs` with `stream`): the description states no type for their events.
- The preview API, the Realtime WebSocket protocol and webhooks: the pinned description holds none of them.
- A resource's address is yours to give: `endpoint` is the address Azure shows for it, to which `/openai/v1` is added.

## Notice

The description in `Tests/Fixtures` is Microsoft's and keeps its own licence (MIT, `Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add. This package is independent of Microsoft and of OpenAI.
