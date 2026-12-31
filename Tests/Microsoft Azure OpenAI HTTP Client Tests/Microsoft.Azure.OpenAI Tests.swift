#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Microsoft_Azure_OpenAI
    import Microsoft_Azure_OpenAI_HTTP_Client
    import Synchronization
    import Testing

    @Suite
    struct `Microsoft.Azure.OpenAI Tests` {}

    extension `Microsoft.Azure.OpenAI Tests` {
        static let request = Microsoft.Azure.OpenAI.API.Chat.Completions.Request.Create(
            messages: [.chatCompletionRequestUserMessage(.init(content: .text("Hello!")))],
            model: "gpt-test"
        )

        static func sent(
            _ client: (HTTP.Client) throws -> HTTP.Client
        ) async throws -> HTTP.Router.Request {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, content: [])
            }
            let api = Microsoft.Azure.OpenAI.API(over: try client(network))
            do throws(Microsoft.Azure.OpenAI.Failure) { _ = try await api.chat.completions.create(Self.request) } catch {}
            return try #require(asked.withLock { $0.first })
        }

        static func content(_ request: HTTP.Router.Request) -> String {
            String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
        }

        @Test
        func `the client sends a call to the resource with the key in api-key`() async throws {
            let request = try await Self.sent { network in
                try Microsoft.Azure.OpenAI.client(
                    key: try Microsoft.Azure.OpenAI.Key("k-test"),
                    endpoint: IETF.RFC.`3986`.URI(unchecked: "https://shop.openai.azure.com"),
                    over: network
                )
            }

            #expect(request.method == .post)
            #expect(request.target.reference == "https://shop.openai.azure.com/openai/v1/chat/completions")
            #expect(request.headers[try .init("api-key")].first?.text == "k-test")
            #expect(request.headers[.authorization].isEmpty)
            #expect(request.headers[.contentType].first?.text == "application/json")
            #expect(
                Self.content(request)
                    == #"{"messages":[{"content":"Hello!","role":"user"}],"model":"gpt-test","stream":false}"#
            )
        }

        @Test
        func `the client sends a token as a bearer token`() async throws {
            let request = try await Self.sent { network in
                try Microsoft.Azure.OpenAI.client(
                    token: try Microsoft.Azure.OpenAI.Token("t-test"),
                    endpoint: IETF.RFC.`3986`.URI(unchecked: "https://shop.openai.azure.com/"),
                    over: network
                )
            }

            #expect(request.target.reference == "https://shop.openai.azure.com/openai/v1/chat/completions")
            #expect(request.headers[.authorization].first?.text == "Bearer t-test")
            #expect(request.headers[try .init("api-key")].isEmpty)
        }

        @Test
        func `the client keeps the path of the endpoint before that of the resource`() async throws {
            let request = try await Self.sent { network in
                try Microsoft.Azure.OpenAI.client(
                    key: try Microsoft.Azure.OpenAI.Key("k-test"),
                    endpoint: IETF.RFC.`3986`.URI(unchecked: "https://gateway.example.com/azure/"),
                    over: network
                )
            }

            #expect(request.target.reference == "https://gateway.example.com/azure/openai/v1/chat/completions")
        }
    }
#endif
