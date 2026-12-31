# Notice

`openapi.json` in this folder is the description of the Azure OpenAI v1 API, copied unchanged from
https://github.com/Azure/azure-rest-api-specs, file
`specification/ai/data-plane/OpenAI.v1/azure-v1-v1-generated.json` on `main`. The weekly update (`.github/workflows/update.yml`) copies it again, from the address in `source.json`, so the history of the file says when its copy was made.
It is licensed under the MIT Licence, the text of which is in `LICENSE`, unchanged from there. The file names the
licence of https://github.com/openai/openai-openapi; that text is in `LICENSE-openai-openapi`. The update stops
when either text changes.

The file was not changed by us. What we read differently is in `profile.json`, under `corrections`:

- The `api-version` query parameter is left out of every operation. The description says the service takes `v1`
  where it is not given.
- A chat completion and a completion may be streamed: the description lists the streamed part beside the whole
  reply in one schema, or not at all. A response stream is typed by `OpenAI.ResponseStreamEvent`, which the
  description offers as `text/event-stream` with no schema.
- Sixteen timestamps are stated both as an integer and as a date-time string. They are integers, as the
  description's own examples show.
- `expires_after` of a file upload is sent as bracketed form fields and is optional, and a file is bytes, as in
  https://github.com/openai/openai-openapi.
- Fields that the description's own examples carry and its schemas lack or forbid (`response_id` of the audio
  events, `store` of a response, `last_used_at` of a vector store, and `null` for `error` of an eval run and
  `instructions` of a run or usage per model).
- The error reply is read in the envelope `{"error": {...}}`, and also without it.
- A list call that the generator would name `get` is named `list`.
