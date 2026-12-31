#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Form
    import Microsoft_Azure_OpenAI
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("MicrosoftAzureOpenAIContracts.API.Batches.List.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Batches.List.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Batches.Create.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Batches.Create.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Batches.Get.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Batches.Get.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Batches.Cancel.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Batches.Cancel.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Chat.Completions.Create.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Chat.Completions.Create.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Chat.Completions.CreateStream.route", expected: 2) {
                Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Chat.Completions.CreateStream.route)
            }
            Self.record("MicrosoftAzureOpenAIContracts.API.Completions.Create.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Completions.Create.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Completions.CreateStream.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Completions.CreateStream.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Containers.Files.Content.Get.route", expected: 4) {
                Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Containers.Files.Content.Get.route)
            }
            Self.record("MicrosoftAzureOpenAIContracts.API.Containers.Files.List.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Containers.Files.List.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Containers.Files.Create.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Containers.Files.Create.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Containers.Files.Get.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Containers.Files.Get.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Containers.Files.Delete.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Containers.Files.Delete.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Containers.List.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Containers.List.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Containers.Create.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Containers.Create.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Containers.Get.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Containers.Get.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Containers.Delete.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Containers.Delete.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Conversations.Items.List.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Conversations.Items.List.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Conversations.Items.Create.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Conversations.Items.Create.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Conversations.Items.Get.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Conversations.Items.Get.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Conversations.Items.Delete.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Conversations.Items.Delete.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Conversations.Create.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Conversations.Create.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Conversations.Get.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Conversations.Get.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Conversations.Update.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Conversations.Update.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Conversations.Delete.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Conversations.Delete.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Embeddings.Create.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Embeddings.Create.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.List.route", expected: 4) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.List.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Get.route", expected: 4) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Evals.Runs.OutputItems.Get.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Evals.Runs.List.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Evals.Runs.List.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Evals.Runs.Create.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Evals.Runs.Create.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Evals.Runs.Get.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Evals.Runs.Get.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Evals.Runs.Cancel.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Evals.Runs.Cancel.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Evals.Runs.Delete.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Evals.Runs.Delete.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Evals.List.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Evals.List.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Evals.Create.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Evals.Create.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Evals.Get.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Evals.Get.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Evals.Update.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Evals.Update.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Evals.Delete.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Evals.Delete.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Files.Content.Get.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Files.Content.Get.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Files.List.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Files.List.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Files.Create.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Files.Create.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Files.Get.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Files.Get.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Files.Delete.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Files.Delete.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Run.Create.route", expected: 2) {
                Benchmark.consume(MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Run.Create.route)
            }
            Self.record("MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Validate.Create.route", expected: 2) {
                Benchmark.consume(MicrosoftAzureOpenAIContracts.API.FineTuning.Alpha.Graders.Validate.Create.route)
            }
            Self.record("MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.List.route", expected: 3) {
                Benchmark.consume(MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.List.route)
            }
            Self.record("MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Create.route", expected: 3) {
                Benchmark.consume(MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Create.route)
            }
            Self.record("MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Delete.route", expected: 3) {
                Benchmark.consume(MicrosoftAzureOpenAIContracts.API.FineTuning.Checkpoints.Permissions.Delete.route)
            }
            Self.record("MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Get.route", expected: 4) {
                Benchmark.consume(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Get.route)
            }
            Self.record("MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Create.route", expected: 4) {
                Benchmark.consume(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.Copy.Create.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.List.route", expected: 3) {
                Benchmark.consume(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Checkpoints.List.route)
            }
            Self.record("MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Events.List.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Events.List.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.List.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.List.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Create.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Create.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Get.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Get.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Cancel.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Cancel.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Pause.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Pause.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Resume.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.FineTuning.Jobs.Resume.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Models.List.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Models.List.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Models.Get.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Models.Get.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Models.Delete.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Models.Delete.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Create.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Create.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Accept.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Accept.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Hangup.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Hangup.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Refer.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Refer.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Reject.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Realtime.Calls.Reject.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets.Create.route", expected: 2) {
                Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Realtime.ClientSecrets.Create.route)
            }
            Self.record("MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Create.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Realtime.Sessions.Create.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Create.route", expected: 3) {
                Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Realtime.TranscriptionSessions.Create.route)
            }
            Self.record("MicrosoftAzureOpenAIContracts.API.Responses.InputItems.List.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Responses.InputItems.List.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Responses.Create.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Responses.Create.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Responses.CreateStream.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Responses.CreateStream.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Responses.Get.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Responses.Get.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Responses.GetStream.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Responses.GetStream.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Responses.Delete.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Responses.Delete.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Responses.Cancel.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Responses.Cancel.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Threads.Runs.Steps.List.route", expected: 4) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Threads.Runs.Steps.List.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Threads.Runs.Steps.Get.route", expected: 4) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Threads.Runs.Steps.Get.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Threads.Runs.CreateRequest.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Threads.Runs.CreateRequest.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Threads.Runs.List.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Threads.Runs.List.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Threads.Runs.CreateThreadId.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Threads.Runs.CreateThreadId.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Threads.Runs.Get.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Threads.Runs.Get.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Threads.Runs.Update.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Threads.Runs.Update.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Threads.Runs.Cancel.route", expected: 4) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Threads.Runs.Cancel.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Threads.Runs.SubmitToolOutputs.route", expected: 4) {
                Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Threads.Runs.SubmitToolOutputs.route)
            }
            Self.record("MicrosoftAzureOpenAIContracts.API.Threads.Messages.List.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Threads.Messages.List.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Threads.Messages.Create.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Threads.Messages.Create.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Threads.Messages.Get.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Threads.Messages.Get.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Threads.Messages.Update.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Threads.Messages.Update.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Threads.Messages.Delete.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Threads.Messages.Delete.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Threads.Create.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Threads.Create.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Threads.Get.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Threads.Get.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Threads.Update.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Threads.Update.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.Threads.Delete.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.Threads.Delete.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.List.route", expected: 4) {
                Benchmark.consume(MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Files.List.route)
            }
            Self.record("MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Create.route", expected: 3) {
                Benchmark.consume(MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Create.route)
            }
            Self.record("MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Get.route", expected: 3) {
                Benchmark.consume(MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Get.route)
            }
            Self.record("MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Cancel.route", expected: 4) {
                Benchmark.consume(MicrosoftAzureOpenAIContracts.API.VectorStores.FileBatches.Cancel.route)
            }
            Self.record("MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Content.Get.route", expected: 4) {
                Benchmark.consume(MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Content.Get.route)
            }
            Self.record("MicrosoftAzureOpenAIContracts.API.VectorStores.Files.List.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.VectorStores.Files.List.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Create.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Create.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Get.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Get.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Update.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Update.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Delete.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.VectorStores.Files.Delete.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.VectorStores.List.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.VectorStores.List.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.VectorStores.Create.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.VectorStores.Create.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.VectorStores.Get.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.VectorStores.Get.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.VectorStores.Update.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.VectorStores.Update.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.VectorStores.Delete.route", expected: 2) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.VectorStores.Delete.route) }
            Self.record("MicrosoftAzureOpenAIContracts.API.VectorStores.Search.route", expected: 3) { Benchmark.consume(MicrosoftAzureOpenAIContracts.API.VectorStores.Search.route) }
            Self.record("Microsoft.Azure.OpenAI.Joined.Fields.shape", expected: 2) { Benchmark.consume(Microsoft.Azure.OpenAI.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Microsoft.Azure.OpenAI.Joined.Fields.shape(in:)", expected: 2) { Benchmark.consume(Microsoft.Azure.OpenAI.Joined<Swift.Int64>.fields.shape(in: &trail)) }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Microsoft.Azure.OpenAI.Joined.Fields.parse(_:)", expected: 3) { do { Benchmark.consume(try Microsoft.Azure.OpenAI.Joined<Swift.Int64>.fields.parse(&node)) } catch {} }
            }
            do {
                var node = Form.Node.empty
                let joined: Microsoft.Azure.OpenAI.Joined<Swift.Int64> = [1, 2]
                Self.record("Microsoft.Azure.OpenAI.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Microsoft.Azure.OpenAI.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
