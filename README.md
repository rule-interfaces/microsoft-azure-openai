# microsoft-azure-openai

An unofficial interface for the Microsoft API. Not affiliated with or endorsed by Microsoft.

Azure OpenAI's API in Microsoft Foundry as a typed interface.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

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

## Interface

### Microsoft_Azure_OpenAI

- `Microsoft.Azure.OpenAI.API` (typealias)
- `Microsoft.Azure.OpenAI.Joined` (struct)
- `Microsoft.Azure.OpenAI.Joined.Fields` (struct)
- `Microsoft.Azure.OpenAI.Joined.Fields.Buffer` (typealias)
- `Microsoft.Azure.OpenAI.Joined.Fields.Failure` (typealias)
- `Microsoft.Azure.OpenAI.Joined.Fields.Input` (typealias)
- `Microsoft.Azure.OpenAI.Joined.Fields.Output` (typealias)
- `Microsoft.Azure.OpenAI.Key` (struct)
- `Microsoft.Azure.OpenAI.Key.Error` (enum)
- `Microsoft.Azure.OpenAI.Path` (struct)
- `Microsoft.Azure.OpenAI.Path.Batch` (struct)
- `Microsoft.Azure.OpenAI.Path.Batches` (struct)
- `Microsoft.Azure.OpenAI.Path.Chat` (struct)
- `Microsoft.Azure.OpenAI.Path.Chat.Completions` (struct)
- `Microsoft.Azure.OpenAI.Path.Completions` (struct)
- `Microsoft.Azure.OpenAI.Path.Container` (struct)
- `Microsoft.Azure.OpenAI.Path.Container.File` (struct)
- `Microsoft.Azure.OpenAI.Path.Container.File.Content` (struct)
- `Microsoft.Azure.OpenAI.Path.Container.Files` (struct)
- `Microsoft.Azure.OpenAI.Path.Containers` (struct)
- `Microsoft.Azure.OpenAI.Path.Conversation` (struct)
- `Microsoft.Azure.OpenAI.Path.Conversation.Item` (struct)
- `Microsoft.Azure.OpenAI.Path.Conversation.Items` (struct)
- `Microsoft.Azure.OpenAI.Path.Conversations` (struct)
- `Microsoft.Azure.OpenAI.Path.Embeddings` (struct)
- `Microsoft.Azure.OpenAI.Path.Eval` (struct)
- `Microsoft.Azure.OpenAI.Path.Eval.Run` (struct)
- `Microsoft.Azure.OpenAI.Path.Eval.Run.OutputItem` (struct)
- `Microsoft.Azure.OpenAI.Path.Eval.Run.OutputItems` (struct)
- `Microsoft.Azure.OpenAI.Path.Eval.Runs` (struct)
- `Microsoft.Azure.OpenAI.Path.Evals` (struct)
- `Microsoft.Azure.OpenAI.Path.File` (struct)
- `Microsoft.Azure.OpenAI.Path.File.Content` (struct)
- `Microsoft.Azure.OpenAI.Path.Files` (struct)
- `Microsoft.Azure.OpenAI.Path.FineTuning` (struct)
- `Microsoft.Azure.OpenAI.Path.FineTuning.Alpha` (struct)
- `Microsoft.Azure.OpenAI.Path.FineTuning.Alpha.Graders` (struct)
- `Microsoft.Azure.OpenAI.Path.FineTuning.Alpha.Graders.Run` (struct)
- `Microsoft.Azure.OpenAI.Path.FineTuning.Alpha.Graders.Validate` (struct)
- `Microsoft.Azure.OpenAI.Path.FineTuning.Checkpoints` (struct)
- `Microsoft.Azure.OpenAI.Path.FineTuning.FineTunedModelCheckpoint` (struct)
- `Microsoft.Azure.OpenAI.Path.FineTuning.FineTunedModelCheckpoint.Permission` (struct)
- `Microsoft.Azure.OpenAI.Path.FineTuning.FineTunedModelCheckpoint.Permissions` (struct)
- `Microsoft.Azure.OpenAI.Path.FineTuning.FineTuningJob` (struct)
- `Microsoft.Azure.OpenAI.Path.FineTuning.FineTuningJob.Checkpoints` (struct)
- `Microsoft.Azure.OpenAI.Path.FineTuning.FineTuningJob.Events` (struct)
- `Microsoft.Azure.OpenAI.Path.FineTuning.FineTuningJob.FineTuningCheckpoint` (struct)
- `Microsoft.Azure.OpenAI.Path.FineTuning.FineTuningJob.FineTuningCheckpoint.Copy` (struct)
- `Microsoft.Azure.OpenAI.Path.FineTuning.Jobs` (struct)
- `Microsoft.Azure.OpenAI.Path.Model` (struct)
- `Microsoft.Azure.OpenAI.Path.Models` (struct)
- `Microsoft.Azure.OpenAI.Path.Realtime` (struct)
- `Microsoft.Azure.OpenAI.Path.Realtime.Call` (struct)
- `Microsoft.Azure.OpenAI.Path.Realtime.Calls` (struct)
- `Microsoft.Azure.OpenAI.Path.Realtime.ClientSecrets` (struct)
- `Microsoft.Azure.OpenAI.Path.Realtime.Sessions` (struct)
- `Microsoft.Azure.OpenAI.Path.Realtime.TranscriptionSessions` (struct)
- `Microsoft.Azure.OpenAI.Path.Response` (struct)
- `Microsoft.Azure.OpenAI.Path.Response.InputItems` (struct)
- `Microsoft.Azure.OpenAI.Path.Responses` (struct)
- `Microsoft.Azure.OpenAI.Path.Thread` (struct)
- `Microsoft.Azure.OpenAI.Path.Thread.Message` (struct)
- `Microsoft.Azure.OpenAI.Path.Thread.Messages` (struct)
- `Microsoft.Azure.OpenAI.Path.Thread.Run` (struct)
- `Microsoft.Azure.OpenAI.Path.Thread.Run.Step` (struct)
- `Microsoft.Azure.OpenAI.Path.Thread.Run.Steps` (struct)
- `Microsoft.Azure.OpenAI.Path.Thread.Runs` (struct)
- `Microsoft.Azure.OpenAI.Path.Threads` (struct)
- `Microsoft.Azure.OpenAI.Path.Threads.Runs` (struct)
- `Microsoft.Azure.OpenAI.Path.VectorStore` (struct)
- `Microsoft.Azure.OpenAI.Path.VectorStore.Batch` (struct)
- `Microsoft.Azure.OpenAI.Path.VectorStore.Batch.Files` (struct)
- `Microsoft.Azure.OpenAI.Path.VectorStore.File` (struct)
- `Microsoft.Azure.OpenAI.Path.VectorStore.File.Content` (struct)
- `Microsoft.Azure.OpenAI.Path.VectorStore.FileBatches` (struct)
- `Microsoft.Azure.OpenAI.Path.VectorStore.Files` (struct)
- `Microsoft.Azure.OpenAI.Path.VectorStores` (struct)
- `Microsoft.Azure.OpenAI.Token` (struct)
- `Microsoft.Azure.OpenAI.Token.Error` (enum)
- `MicrosoftAzureOpenAIContracts` (enum)
- `MicrosoftAzureOpenAIContracts.API` (struct)
- `MicrosoftAzureOpenAIContracts.API.Batches` (struct)
- `MicrosoftAzureOpenAIContracts.API.Batches.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Batches.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.Batches.Reply.Cancel` (struct)
- `MicrosoftAzureOpenAIContracts.API.Batches.Reply.Cancel.Object` (enum)
- `MicrosoftAzureOpenAIContracts.API.Batches.Reply.Cancel.Status` (enum)
- `MicrosoftAzureOpenAIContracts.API.Batches.Reply.CancelHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Batches.Reply.CancelHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Batches.Reply.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.Batches.Reply.Create.Object` (enum)
- `MicrosoftAzureOpenAIContracts.API.Batches.Reply.Create.Status` (enum)
- `MicrosoftAzureOpenAIContracts.API.Batches.Reply.CreateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Batches.Reply.CreateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Batches.Reply.Get` (struct)
- `MicrosoftAzureOpenAIContracts.API.Batches.Reply.Get.Object` (enum)
- `MicrosoftAzureOpenAIContracts.API.Batches.Reply.Get.Status` (enum)
- `MicrosoftAzureOpenAIContracts.API.Batches.Reply.GetHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Batches.Reply.GetHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Batches.Reply.ListHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Batches.Reply.ListHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Batches.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.Batches.Request.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.Batches.Request.Create.CompletionWindow` (enum)
- `MicrosoftAzureOpenAIContracts.API.Batches.Request.Create.Endpoint` (enum)
- `MicrosoftAzureOpenAIContracts.API.Batches.Request.ListQuery` (struct)
- `MicrosoftAzureOpenAIContracts.API.Chat` (struct)
- `MicrosoftAzureOpenAIContracts.API.Chat.Completions` (struct)
- `MicrosoftAzureOpenAIContracts.API.Chat.Completions.CreateStream.Part` (typealias)
- `MicrosoftAzureOpenAIContracts.API.Chat.Completions.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Chat.Completions.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.Chat.Completions.Reply.CreateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Chat.Completions.Reply.CreateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.FunctionCall` (enum)
- `MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.FunctionCall.Choice` (enum)
- `MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.Modalities` (enum)
- `MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.PromptCacheRetention` (enum)
- `MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.ReasoningEffort` (enum)
- `MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.Tools` (enum)
- `MicrosoftAzureOpenAIContracts.API.Chat.Completions.Request.Create.Verbosity` (enum)
- `MicrosoftAzureOpenAIContracts.API.Chat.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Completions` (struct)
- `MicrosoftAzureOpenAIContracts.API.Completions.CreateStream.Part` (typealias)
- `MicrosoftAzureOpenAIContracts.API.Completions.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Completions.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.Completions.Reply.CreateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Completions.Reply.CreateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Completions.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.Completions.Request.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.Completions.Request.Create.Prompt` (enum)
- `MicrosoftAzureOpenAIContracts.API.Containers` (struct)
- `MicrosoftAzureOpenAIContracts.API.Containers.Files` (struct)
- `MicrosoftAzureOpenAIContracts.API.Containers.Files.Content` (struct)
- `MicrosoftAzureOpenAIContracts.API.Containers.Files.Content.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Containers.Files.Content.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.Containers.Files.Content.Reply.GetHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Containers.Files.Content.Reply.GetHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Containers.Files.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.CreateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.CreateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.DeleteHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.DeleteHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.GetHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.GetHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.ListHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Containers.Files.Reply.ListHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Containers.Files.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.Containers.Files.Request.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.Containers.Files.Request.Create.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Containers.Files.Request.ListQuery` (struct)
- `MicrosoftAzureOpenAIContracts.API.Containers.Files.Request.ListQuery.Order` (enum)
- `MicrosoftAzureOpenAIContracts.API.Containers.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Containers.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.Containers.Reply.CreateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Containers.Reply.CreateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Containers.Reply.DeleteHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Containers.Reply.DeleteHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Containers.Reply.GetHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Containers.Reply.GetHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Containers.Reply.ListHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Containers.Reply.ListHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Containers.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.Containers.Request.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.Containers.Request.Create.MemoryLimit` (enum)
- `MicrosoftAzureOpenAIContracts.API.Containers.Request.ListQuery` (struct)
- `MicrosoftAzureOpenAIContracts.API.Containers.Request.ListQuery.Order` (enum)
- `MicrosoftAzureOpenAIContracts.API.Conversations` (struct)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Items` (struct)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Items.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.CreateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.CreateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.DeleteHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.DeleteHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.GetHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.GetHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.ListHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Items.Reply.ListHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.CreateQuery` (struct)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.GetQuery` (struct)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.ListQuery` (struct)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Items.Request.ListQuery.Order` (enum)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Reply.CreateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Reply.CreateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Reply.DeleteHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Reply.DeleteHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Reply.GetHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Reply.GetHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Reply.UpdateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Reply.UpdateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Request.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.Conversations.Request.Update` (struct)
- `MicrosoftAzureOpenAIContracts.API.Embeddings` (struct)
- `MicrosoftAzureOpenAIContracts.API.Embeddings.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Embeddings.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.Embeddings.Reply.CreateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Embeddings.Reply.CreateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Embeddings.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.Embeddings.Request.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.Embeddings.Request.Create.EncodingFormat` (enum)
- `MicrosoftAzureOpenAIContracts.API.Embeddings.Request.Create.Input` (enum)
- `MicrosoftAzureOpenAIContracts.API.Evals` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Evals.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.Evals.Reply.CreateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Reply.CreateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Reply.Delete` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Reply.Delete.Object` (enum)
- `MicrosoftAzureOpenAIContracts.API.Evals.Reply.DeleteHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Reply.DeleteHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Reply.GetHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Reply.GetHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Reply.ListHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Reply.ListHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Reply.UpdateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Reply.UpdateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.Evals.Request.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Request.Create.DataSourceConfig` (enum)
- `MicrosoftAzureOpenAIContracts.API.Evals.Request.Create.TestingCriteria` (enum)
- `MicrosoftAzureOpenAIContracts.API.Evals.Request.ListQuery` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Request.ListQuery.Order` (enum)
- `MicrosoftAzureOpenAIContracts.API.Evals.Request.ListQuery.OrderBy` (enum)
- `MicrosoftAzureOpenAIContracts.API.Evals.Request.Update` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Reply.GetHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Reply.GetHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Reply.ListHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Reply.ListHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Request.ListQuery` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Request.ListQuery.Order` (enum)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Request.ListQuery.Status` (enum)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.CancelHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.CancelHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.CreateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.CreateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.Delete` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.Delete.Object` (enum)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.DeleteHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.DeleteHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.GetHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.GetHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.ListHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.Reply.ListHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.Create.DataSource` (enum)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.ListQuery` (struct)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.ListQuery.Order` (enum)
- `MicrosoftAzureOpenAIContracts.API.Evals.Runs.Request.ListQuery.Status` (enum)
- `MicrosoftAzureOpenAIContracts.API.Files` (struct)
- `MicrosoftAzureOpenAIContracts.API.Files.Content` (struct)
- `MicrosoftAzureOpenAIContracts.API.Files.Content.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Files.Content.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.Files.Content.Reply.GetHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Files.Content.Reply.GetHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Files.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Files.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.Files.Reply.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.Files.Reply.Create.Object` (enum)
- `MicrosoftAzureOpenAIContracts.API.Files.Reply.Create.Purpose` (enum)
- `MicrosoftAzureOpenAIContracts.API.Files.Reply.Create.Status` (enum)
- `MicrosoftAzureOpenAIContracts.API.Files.Reply.CreateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Files.Reply.CreateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Files.Reply.DeleteHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Files.Reply.DeleteHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Files.Reply.Get` (struct)
- `MicrosoftAzureOpenAIContracts.API.Files.Reply.Get.Object` (enum)
- `MicrosoftAzureOpenAIContracts.API.Files.Reply.Get.Purpose` (enum)
- `MicrosoftAzureOpenAIContracts.API.Files.Reply.Get.Status` (enum)
- `MicrosoftAzureOpenAIContracts.API.Files.Reply.GetHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Files.Reply.GetHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Files.Reply.ListHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Files.Reply.ListHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Files.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.Files.Request.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.Files.Request.Create.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Files.Request.Create.Values.ExpiresAfter` (struct)
- `MicrosoftAzureOpenAIContracts.API.Files.Request.Create.Values.ExpiresAfter.Anchor` (enum)
- `MicrosoftAzureOpenAIContracts.API.Files.Request.Create.Values.Purpose` (enum)
- `MicrosoftAzureOpenAIContracts.API.Files.Request.ListQuery` (struct)
- `MicrosoftAzureOpenAIContracts.API.Files.Request.ListQuery.Order` (enum)
- `MicrosoftAzureOpenAIContracts.API.FineTuning` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Run` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Run.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Run.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Run.Request.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Run.Request.Create.Grader` (enum)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Validate` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Validate.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Validate.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Validate.Request.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Validate.Request.Create.Grader` (enum)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply.CreateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply.CreateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply.DeleteHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply.DeleteHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply.ListHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Reply.ListHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Request.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Request.ListQuery` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Request.ListQuery.Order` (enum)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Reply.CreateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Reply.CreateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Reply.GetHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Reply.GetHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.CreateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.CreateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.CreateHeaders.Values.AoaiCopyFtCheckpoints` (enum)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.GetHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.GetHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Request.GetHeaders.Values.AoaiCopyFtCheckpoints` (enum)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Reply.ListHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Reply.ListHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Request.ListQuery` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Events` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Events.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Events.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Events.Reply.ListHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Events.Reply.ListHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Events.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Events.Request.ListQuery` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.CancelHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.CancelHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.CreateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.CreateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.GetHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.GetHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.ListHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.ListHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.PauseHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.PauseHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.ResumeHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Reply.ResumeHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Request.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Request.Create.Model` (enum)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Request.Create.Model.Choice` (enum)
- `MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Request.ListQuery` (struct)
- `MicrosoftAzureOpenAIContracts.API.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Models` (struct)
- `MicrosoftAzureOpenAIContracts.API.Models.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Models.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.Models.Reply.DeleteHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Models.Reply.DeleteHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Models.Reply.GetHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Models.Reply.GetHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Models.Reply.ListHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Models.Reply.ListHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Realtime` (struct)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Calls` (struct)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Reply.CreateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Reply.CreateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept` (struct)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.MaxOutputTokens` (enum)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.OutputModalities` (enum)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.ToolChoice` (enum)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.ToolChoice.Choice` (enum)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.Tools` (enum)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.Tracing` (enum)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Accept.TypeValue` (enum)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Create.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Refer` (struct)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Request.Reject` (struct)
- `MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets` (struct)
- `MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets.Reply.CreateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets.Reply.CreateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets.Request.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Sessions` (struct)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Reply.CreateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Reply.CreateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create.MaxResponseOutputTokens` (enum)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create.Modalities` (enum)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create.Tracing` (enum)
- `MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Request.Create.Tracing.Object` (struct)
- `MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions` (struct)
- `MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Reply.CreateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Reply.CreateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Request.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Request.Create.InputAudioFormat` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses` (struct)
- `MicrosoftAzureOpenAIContracts.API.Responses.CreateStream.Part` (typealias)
- `MicrosoftAzureOpenAIContracts.API.Responses.GetStream.Part` (typealias)
- `MicrosoftAzureOpenAIContracts.API.Responses.InputItems` (struct)
- `MicrosoftAzureOpenAIContracts.API.Responses.InputItems.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Responses.InputItems.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.InputItems.Reply.ListHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Responses.InputItems.Reply.ListHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Responses.InputItems.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.InputItems.Request.ListQuery` (struct)
- `MicrosoftAzureOpenAIContracts.API.Responses.InputItems.Request.ListQuery.Order` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel` (struct)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.Instructions` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.Object` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.PromptCacheRetention` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.Status` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.ToolChoice` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.ToolChoice.Choice` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Cancel.Truncation` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.CancelHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.CancelHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.Instructions` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.Object` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.PromptCacheRetention` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.Status` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.ToolChoice` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.ToolChoice.Choice` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Create.Truncation` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.CreateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.CreateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Delete` (struct)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Delete.Deleted` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Delete.Object` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.DeleteHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.DeleteHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get` (struct)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.Instructions` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.Object` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.PromptCacheRetention` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.Status` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.ToolChoice` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.ToolChoice.Choice` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.Get.Truncation` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.GetHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Responses.Reply.GetHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Responses.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Request.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.PromptCacheRetention` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.ToolChoice` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.ToolChoice.Choice` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Request.Create.Truncation` (enum)
- `MicrosoftAzureOpenAIContracts.API.Responses.Request.GetQuery` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Threads.Messages` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Messages.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.CreateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.CreateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.DeleteHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.DeleteHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.GetHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.GetHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.ListHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.ListHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.UpdateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Messages.Reply.UpdateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Create.Content` (enum)
- `MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Create.Content.List` (enum)
- `MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Create.Role` (enum)
- `MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.ListQuery` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.ListQuery.Order` (enum)
- `MicrosoftAzureOpenAIContracts.API.Threads.Messages.Request.Update` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.Threads.Reply.CreateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Reply.CreateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Reply.DeleteHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Reply.DeleteHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Reply.GetHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Reply.GetHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Reply.UpdateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Reply.UpdateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.Threads.Request.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Request.Update` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Runs` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Runs.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.CreateRequest` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.CreateThreadId` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.CreateThreadId.ReasoningEffort` (enum)
- `MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.ListQuery` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.ListQuery.Order` (enum)
- `MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.SubmitToolOutputs` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Runs.Request.Update` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Runs.Steps` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Runs.Steps.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.Threads.Runs.Steps.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.Threads.Runs.Steps.Request.ListQuery` (struct)
- `MicrosoftAzureOpenAIContracts.API.Threads.Runs.Steps.Request.ListQuery.Order` (enum)
- `MicrosoftAzureOpenAIContracts.API.VectorStores` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Reply.ListHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Reply.ListHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Request.ListQuery` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Request.ListQuery.Filter` (enum)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.Request.ListQuery.Order` (enum)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply.CancelHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply.CancelHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply.CreateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply.CreateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply.GetHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Reply.GetHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Request.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Files` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Content` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Content.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Content.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Content.Reply.GetHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Content.Reply.GetHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.CreateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.CreateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.DeleteHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.DeleteHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.GetHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.GetHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.ListHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.ListHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.UpdateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Reply.UpdateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.ListQuery` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.ListQuery.Filter` (enum)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.ListQuery.Order` (enum)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Request.Update` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Interface` (protocol)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Reply` (enum)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.CreateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.CreateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.DeleteHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.DeleteHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.GetHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.GetHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.ListHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.ListHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.SearchHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.SearchHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.UpdateHeaders` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Reply.UpdateHeaders.Values` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Request` (enum)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Create` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Request.ListQuery` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Request.ListQuery.Order` (enum)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Search` (struct)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Search.Filters` (enum)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Search.Query` (enum)
- `MicrosoftAzureOpenAIContracts.API.VectorStores.Request.Update` (struct)

### Microsoft_Azure_OpenAI_Test_Support

- `MicrosoftAzureOpenAIContracts.API.Laws` (enum)

### Microsoft_Azure_OpenAI_Types

- `540` (generated declarations)

### Microsoft_Azure_OpenAI_Types_1

- `905` (generated declarations)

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
